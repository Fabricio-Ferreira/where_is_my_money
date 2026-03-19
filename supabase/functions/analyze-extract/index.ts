import { serve } from "https://deno.land/std@0.168.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

const AI_MODEL = "gpt-4o-mini";
const CATEGORIZATION_BATCH_SIZE = 30;

const VALID_CATEGORIES = [
  "alimentacao",
  "transporte",
  "moradia",
  "saude",
  "educacao",
  "lazer",
  "compras",
  "servicos",
  "transferencia_pessoal",
  "salario",
  "investimento",
  "financeiro",
  "utilidades",
  "outros",
] as const;

const CATEGORY_LABELS: Record<string, string> = {
  alimentacao: "Alimentação",
  transporte: "Transporte",
  moradia: "Moradia",
  saude: "Saúde",
  educacao: "Educação",
  lazer: "Lazer",
  compras: "Compras",
  servicos: "Serviços",
  transferencia_pessoal: "Transferência Pessoal",
  salario: "Salário",
  investimento: "Investimento",
  financeiro: "Financeiro",
  utilidades: "Utilidades",
  outros: "Outros",
};

interface TransactionRow {
  upload_id: string;
  transaction_date: string;
  description: string;
  amount: number;
  type: "income" | "expense";
  category: string;
  original_line: string;
}

interface ParsedEntry {
  transaction_date: string;
  description: string;
  amount: number;
  type: "income" | "expense";
  original_line: string;
  identifier?: string;
}

function getRequiredEnv(variableName: string): string {
  const value = Deno.env.get(variableName);
  if (!value) {
    throw new Error(`Missing ${variableName}`);
  }
  return value;
}

serve(async (req: Request) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { status: 200, headers: corsHeaders });
  }

  try {
    const supabaseUrl = getRequiredEnv("SUPABASE_URL");
    const supabaseServiceKey = getRequiredEnv("SUPABASE_SERVICE_ROLE_KEY");
    const openaiApiKey = Deno.env.get("OPENAI_API_KEY") ?? "";

    const supabase = createClient(supabaseUrl, supabaseServiceKey);
    const { upload_id } = await req.json();

    if (!upload_id) {
      throw new Error("upload_id is required");
    }

    await supabase
      .from("uploads")
      .update({ status: "processing" })
      .eq("id", upload_id);

    const { data: upload, error: uploadError } = await supabase
      .from("uploads")
      .select("*")
      .eq("id", upload_id)
      .single();

    if (uploadError || !upload) {
      throw new Error(`Upload not found: ${uploadError?.message}`);
    }

    const { data: fileData, error: fileError } = await supabase.storage
      .from("extracts")
      .download(upload.file_path);

    if (fileError || !fileData) {
      throw new Error(`File download failed: ${fileError?.message}`);
    }

    let parsedEntries: ParsedEntry[] = [];

    if (upload.file_type === "csv") {
      parsedEntries = parseCSV(await fileData.text(), upload_id);
    } else if (upload.file_type === "ofx") {
      parsedEntries = parseOFX(await fileData.text(), upload_id);
    } else if (upload.file_type === "pdf") {
      parsedEntries = await parsePDF(fileData, upload_id, openaiApiKey);
    } else {
      parsedEntries = parsePlainText(await fileData.text(), upload_id);
    }

    const filteredEntries = filterPairedTransactions(parsedEntries);

    let transactions: TransactionRow[] = filteredEntries.map((e) => ({
      upload_id,
      transaction_date: e.transaction_date,
      description: e.description,
      amount: e.amount,
      type: e.type,
      category: "outros",
      original_line: e.original_line,
    }));

    if (openaiApiKey && transactions.length > 0) {
      transactions = await categorizeWithAI(transactions, openaiApiKey);
    }

    if (transactions.length > 0) {
      const { error: insertError } = await supabase
        .from("transactions")
        .insert(transactions);
      if (insertError) {
        console.error("Transaction insert error:", insertError);
      }
    }

    const totalIncome = transactions
      .filter((t) => t.type === "income")
      .reduce((sum, t) => sum + t.amount, 0);
    const totalExpense = transactions
      .filter((t) => t.type === "expense")
      .reduce((sum, t) => sum + t.amount, 0);

    const categoryBreakdown: Record<string, number> = {};
    for (const t of transactions.filter((t) => t.type === "expense")) {
      categoryBreakdown[t.category] =
        (categoryBreakdown[t.category] || 0) + t.amount;
    }

    const insights = openaiApiKey
      ? await generateAIInsights(
          transactions,
          totalIncome,
          totalExpense,
          categoryBreakdown,
          openaiApiKey,
        )
      : generateBasicInsights(
          transactions,
          totalIncome,
          totalExpense,
          categoryBreakdown,
        );

    const { data: analysis, error: analysisError } = await supabase
      .from("analyses")
      .insert({
        upload_id,
        user_id: upload.user_id,
        summary: {
          categories: categoryBreakdown,
          category_labels: CATEGORY_LABELS,
        },
        insights,
        total_income: totalIncome,
        total_expense: totalExpense,
      })
      .select()
      .single();

    if (analysisError) {
      throw new Error(`Analysis insert failed: ${analysisError.message}`);
    }

    await supabase
      .from("uploads")
      .update({ status: "completed" })
      .eq("id", upload_id);

    return new Response(
      JSON.stringify({ analysis_id: analysis.id }),
      {
        headers: { ...corsHeaders, "Content-Type": "application/json" },
        status: 200,
      },
    );
  } catch (error) {
    const message = error instanceof Error ? error.message : "Unknown error";
    console.error("Edge function error:", message);

    return new Response(
      JSON.stringify({ error: message }),
      {
        headers: { ...corsHeaders, "Content-Type": "application/json" },
        status: 500,
      },
    );
  }
});

// ---------------------------------------------------------------------------
// Parsers
// ---------------------------------------------------------------------------

function parseCSV(content: string, _uploadId: string): ParsedEntry[] {
  const lines = content.trim().split("\n");
  if (lines.length < 2) return [];

  const header = lines[0].toLowerCase();
  const separator = header.includes(";") ? ";" : ",";
  const headers = header.split(separator).map((h) => h.trim());

  const dateIdx = headers.findIndex((h) =>
    h.includes("data") || h.includes("date")
  );
  const descIdx = headers.findIndex((h) =>
    h.includes("descri") || h.includes("histor") || h.includes("memo")
  );
  const amountIdx = headers.findIndex((h) =>
    h.includes("valor") || h.includes("amount") || h.includes("value")
  );
  const idIdx = headers.findIndex((h) =>
    h.includes("identificador") || h.includes("id")
  );

  const entries: ParsedEntry[] = [];

  for (let i = 1; i < lines.length; i++) {
    const cols = lines[i].split(separator).map((c) =>
      c.trim().replace(/"/g, "")
    );
    if (cols.length < 3) continue;

    const rawDate = cols[dateIdx] || cols[0];
    const description = cols[descIdx] || cols[cols.length - 1] || "";
    const rawAmount = cols[amountIdx] || cols[1] || "0";
    const identifier = idIdx >= 0 ? cols[idIdx] : undefined;

    const amount = parseAmount(rawAmount);
    if (amount === 0 || !description) continue;

    entries.push({
      transaction_date: parseDate(rawDate),
      description,
      amount: Math.abs(amount),
      type: amount >= 0 ? "income" : "expense",
      original_line: lines[i],
      identifier,
    });
  }

  return entries;
}

function parseOFX(content: string, _uploadId: string): ParsedEntry[] {
  const statementBlocks = [
    ...content.matchAll(/<STMTTRN>([\s\S]*?)<\/STMTTRN>/gi),
  ];
  const entries: ParsedEntry[] = [];

  for (const blockMatch of statementBlocks) {
    const block = blockMatch[1];
    const rawDate = extractOfxValue(block, "DTPOSTED");
    const rawAmount = extractOfxValue(block, "TRNAMT");
    const description =
      extractOfxValue(block, "MEMO") ||
      extractOfxValue(block, "NAME") ||
      extractOfxValue(block, "FITID");
    const identifier = extractOfxValue(block, "FITID") || undefined;

    if (!rawDate || !rawAmount || !description) continue;

    const amount = parseFloat(rawAmount);
    if (!Number.isFinite(amount) || amount === 0) continue;

    entries.push({
      transaction_date: parseOfxDate(rawDate),
      description: description.trim(),
      amount: Math.abs(amount),
      type: amount >= 0 ? "income" : "expense",
      original_line: block.trim(),
      identifier,
    });
  }

  return entries;
}

function parsePlainText(content: string, _uploadId: string): ParsedEntry[] {
  const lines = content.trim().split("\n");
  const entries: ParsedEntry[] = [];
  const dateRegex = /(\d{2}[\/\-]\d{2}[\/\-]\d{2,4})/;
  const amountRegex = /[-]?\d+[.,]\d{2}/g;

  for (const line of lines) {
    const dateMatch = line.match(dateRegex);
    const amounts = line.match(amountRegex);
    if (!dateMatch || !amounts) continue;

    const rawAmount = amounts[amounts.length - 1];
    const amount = parseAmount(rawAmount);
    if (amount === 0) continue;

    const description = line
      .replace(dateRegex, "")
      .replace(amountRegex, "")
      .replace(/\s+/g, " ")
      .trim();

    if (!description) continue;

    entries.push({
      transaction_date: parseDate(dateMatch[1]),
      description,
      amount: Math.abs(amount),
      type: amount >= 0 ? "income" : "expense",
      original_line: line,
    });
  }

  return entries;
}

async function parsePDF(
  fileData: Blob,
  uploadId: string,
  openaiApiKey: string,
): Promise<ParsedEntry[]> {
  const buffer = await fileData.arrayBuffer();
  const extractedText = extractReadableTextFromPdf(buffer);

  if (!extractedText || extractedText.length < 50) {
    console.error("Could not extract enough text from PDF");
    return [];
  }

  if (openaiApiKey) {
    return await extractTransactionsWithAI(
      extractedText,
      uploadId,
      openaiApiKey,
    );
  }

  return parsePlainText(extractedText, uploadId);
}

// ---------------------------------------------------------------------------
// PDF text extraction
// ---------------------------------------------------------------------------

function extractReadableTextFromPdf(buffer: ArrayBuffer): string {
  const bytes = new Uint8Array(buffer);
  const raw = Array.from(bytes, (b) => String.fromCharCode(b)).join("");

  const textSegments: string[] = [];

  const parenRegex = /\(([^\\)]{3,})\)/g;
  let m: RegExpExecArray | null;
  while ((m = parenRegex.exec(raw)) !== null) {
    const text = m[1].trim();
    if (/[a-zA-Z0-9À-ú]/.test(text)) {
      textSegments.push(text);
    }
  }

  if (textSegments.length > 20) {
    return textSegments.join("\n");
  }

  const readable = raw.match(/[\x20-\x7E\xC0-\xFF]{6,}/g);
  return readable?.join("\n") || "";
}

async function extractTransactionsWithAI(
  text: string,
  _uploadId: string,
  apiKey: string,
): Promise<ParsedEntry[]> {
  const truncated = text.slice(0, 12000);
  const prompt = `Extraia todas as transações bancárias do texto abaixo (extraído de um PDF de extrato bancário brasileiro).

Retorne um JSON com a chave "transactions" contendo um array de objetos com:
- "date": data no formato YYYY-MM-DD
- "description": descrição completa da transação
- "amount": valor numérico (positivo para entradas/receitas, negativo para saídas/despesas)

Ignore cabeçalhos, rodapés, saldos parciais e textos de atendimento.
Capture TODAS as transações individuais.

Texto do extrato:
${truncated}`;

  try {
    const response = await fetch(
      "https://api.openai.com/v1/chat/completions",
      {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          Authorization: `Bearer ${apiKey}`,
        },
        body: JSON.stringify({
          model: AI_MODEL,
          messages: [{ role: "user", content: prompt }],
          temperature: 0,
          response_format: { type: "json_object" },
        }),
      },
    );

    const data = await response.json();
    const content = data.choices?.[0]?.message?.content ?? "{}";
    const parsed = JSON.parse(content);
    const items = parsed.transactions ?? parsed;

    if (!Array.isArray(items)) return [];

    return items
      .filter((item: Record<string, unknown>) => item.amount !== 0)
      .map((item: Record<string, unknown>) => ({
        transaction_date:
          (item.date as string) || new Date().toISOString().split("T")[0],
        description: (item.description as string) || "",
        amount: Math.abs(item.amount as number),
        type: (item.amount as number) >= 0 ? ("income" as const) : ("expense" as const),
        original_line: (item.description as string) || "",
      }));
  } catch (e) {
    console.error("AI PDF extraction failed:", e);
    return parsePlainText(text, _uploadId);
  }
}

// ---------------------------------------------------------------------------
// Parser helpers
// ---------------------------------------------------------------------------

function parseAmount(raw: string): number {
  const cleaned = raw.replace(/\s/g, "").replace("R$", "");

  const hasComma = cleaned.includes(",");
  const hasDot = cleaned.includes(".");

  if (hasComma && hasDot) {
    const lastComma = cleaned.lastIndexOf(",");
    const lastDot = cleaned.lastIndexOf(".");
    if (lastComma > lastDot) {
      return (
        parseFloat(cleaned.replace(/\./g, "").replace(",", ".")) || 0
      );
    }
    return parseFloat(cleaned.replace(/,/g, "")) || 0;
  }

  if (hasComma) {
    return parseFloat(cleaned.replace(",", ".")) || 0;
  }

  return parseFloat(cleaned) || 0;
}

function parseDate(raw: string): string {
  const parts = raw.split(/[\/\-]/);
  if (parts.length !== 3) return new Date().toISOString().split("T")[0];

  let [day, month, year] = parts;
  if (year.length === 2) year = `20${year}`;

  return `${year}-${month.padStart(2, "0")}-${day.padStart(2, "0")}`;
}

function parseOfxDate(raw: string): string {
  const normalized = raw.trim();
  const year = normalized.slice(0, 4);
  const month = normalized.slice(4, 6);
  const day = normalized.slice(6, 8);

  if (!year || !month || !day) {
    return new Date().toISOString().split("T")[0];
  }

  return `${year}-${month}-${day}`;
}

function extractOfxValue(block: string, tagName: string): string {
  const regex = new RegExp(`<${tagName}>([^\\r\\n<]+)`, "i");
  const match = block.match(regex);
  return match?.[1]?.trim() ?? "";
}

// ---------------------------------------------------------------------------
// Paired / internal transaction filter
// ---------------------------------------------------------------------------

function filterPairedTransactions(entries: ParsedEntry[]): ParsedEntry[] {
  const creditCardPattern =
    /valor adicionado na conta por cart[aã]o de cr[eé]dito/i;
  const idsToRemove = new Set<number>();

  for (let i = 0; i < entries.length; i++) {
    if (idsToRemove.has(i)) continue;
    const entry = entries[i];

    if (!creditCardPattern.test(entry.description)) continue;
    if (entry.type !== "income") continue;

    for (let j = 0; j < entries.length; j++) {
      if (i === j || idsToRemove.has(j)) continue;
      const other = entries[j];

      const sameIdentifier =
        entry.identifier &&
        other.identifier &&
        entry.identifier === other.identifier;
      const sameAmount = Math.abs(entry.amount - other.amount) < 0.01;
      const sameDate = entry.transaction_date === other.transaction_date;
      const isExpense = other.type === "expense";

      if (isExpense && sameAmount && (sameIdentifier || sameDate)) {
        idsToRemove.add(i);
        idsToRemove.add(j);
        break;
      }
    }
  }

  return entries.filter((_, idx) => !idsToRemove.has(idx));
}

// ---------------------------------------------------------------------------
// AI categorization (improved prompt + batching)
// ---------------------------------------------------------------------------

async function categorizeWithAI(
  transactions: TransactionRow[],
  apiKey: string,
): Promise<TransactionRow[]> {
  const batches: TransactionRow[][] = [];
  for (let i = 0; i < transactions.length; i += CATEGORIZATION_BATCH_SIZE) {
    batches.push(transactions.slice(i, i + CATEGORIZATION_BATCH_SIZE));
  }

  const results = await Promise.all(
    batches.map((batch) => categorizeBatch(batch, apiKey)),
  );

  return results.flat();
}

async function categorizeBatch(
  batch: TransactionRow[],
  apiKey: string,
): Promise<TransactionRow[]> {
  const descriptions = batch
    .map((t, i) => `${i + 1}. [${t.type}] ${t.description}`)
    .join("\n");

  const prompt = `Você é um analista financeiro especialista em extratos bancários brasileiros.

Categorize cada transação abaixo em EXATAMENTE UMA das categorias:
${VALID_CATEGORIES.join(", ")}

Regras de categorização para transações brasileiras:
- Supermercados, padarias, restaurantes, iFood, delivery, açougues → alimentacao
- ALELO, VR, Sodexo (vale-refeição/alimentação) → alimentacao
- Uber, 99, combustível, estacionamento, pedágio → transporte
- Aluguel, condomínio, LOFT FIANÇA → moradia
- Decoração, móveis, itens para casa → moradia
- UNIMED, plano de saúde, farmácia (RD SAUDE, RAIA, DROGASIL) → saude
- Escola, universidade, cursos, EDUCACIONAL → educacao
- Hotel, viagem, cinema, streaming, esporte → lazer
- Roupas, eletrônicos, shopping → compras
- Assessoria, consultoria, serviços profissionais → servicos
- "Transferência enviada pelo Pix" para PESSOA FÍSICA (CPF) → transferencia_pessoal
- "Transferência enviada pelo Pix" para EMPRESA (CNPJ) → categorize pela empresa
- Salário, receita, "Transferência Recebida" de empresa → salario
- "Aplicação RDB", CDB, investimento → investimento
- "Pagamento de fatura", SAFRA CFI, financiamento, empréstimo → financeiro
- RGE, CPFL, CEEE (energia), Supergasbras (gás), internet, telefone → utilidades
- "Pagamento de boleto" → categorize pelo nome do destinatário
- "Compra no débito" → categorize pelo nome do estabelecimento

Retorne um JSON com a chave "categories" contendo um array de strings, uma por transação, na mesma ordem.

Transações:
${descriptions}`;

  try {
    const response = await fetch(
      "https://api.openai.com/v1/chat/completions",
      {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          Authorization: `Bearer ${apiKey}`,
        },
        body: JSON.stringify({
          model: AI_MODEL,
          messages: [{ role: "user", content: prompt }],
          temperature: 0,
          response_format: { type: "json_object" },
        }),
      },
    );

    const data = await response.json();
    const content = data.choices?.[0]?.message?.content ?? "{}";
    const parsed = JSON.parse(content);
    const categories: string[] = parsed.categories ?? [];

    return batch.map((t, i) => {
      const raw = (categories[i] || "outros").toLowerCase().trim();
      const category = VALID_CATEGORIES.includes(
        raw as (typeof VALID_CATEGORIES)[number],
      )
        ? raw
        : "outros";
      return { ...t, category };
    });
  } catch (e) {
    console.error("AI categorization batch failed:", e);
    return batch;
  }
}

// ---------------------------------------------------------------------------
// AI-powered insights
// ---------------------------------------------------------------------------

async function generateAIInsights(
  transactions: TransactionRow[],
  totalIncome: number,
  totalExpense: number,
  categories: Record<string, number>,
  apiKey: string,
): Promise<Array<{ title: string; description: string }>> {
  const balance = totalIncome - totalExpense;
  const sorted = Object.entries(categories).sort(([, a], [, b]) => b - a);
  const categorySummary = sorted
    .map(
      ([cat, val]) =>
        `- ${CATEGORY_LABELS[cat] || cat}: R$ ${val.toFixed(2)}`,
    )
    .join("\n");

  const topExpenses = transactions
    .filter((t) => t.type === "expense")
    .sort((a, b) => b.amount - a.amount)
    .slice(0, 8)
    .map((t) => `- R$ ${t.amount.toFixed(2)}: ${t.description.slice(0, 60)}`)
    .join("\n");

  const dates = transactions
    .map((t) => t.transaction_date)
    .sort();
  const period =
    dates.length > 0 ? `${dates[0]} a ${dates[dates.length - 1]}` : "N/A";

  const prompt = `Você é um consultor financeiro pessoal analisando o extrato bancário de um cliente brasileiro.

Dados do período (${period}):
- Total de receitas: R$ ${totalIncome.toFixed(2)}
- Total de despesas: R$ ${totalExpense.toFixed(2)}
- Saldo: R$ ${balance.toFixed(2)}
- ${transactions.length} transações processadas

Despesas por categoria:
${categorySummary}

Maiores despesas individuais:
${topExpenses}

Gere entre 4 e 6 insights financeiros acionáveis em português brasileiro.
Cada insight deve ter um título curto e uma descrição com 1-2 frases.

Foque em:
1. Padrões de gastos e o que significam
2. Onde o usuário poderia economizar
3. Gastos notáveis ou fora do padrão
4. Avaliação geral da saúde financeira
5. Proporção de gastos fixos vs variáveis

Retorne um JSON com a chave "insights" contendo um array de objetos com "title" e "description".`;

  try {
    const response = await fetch(
      "https://api.openai.com/v1/chat/completions",
      {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          Authorization: `Bearer ${apiKey}`,
        },
        body: JSON.stringify({
          model: AI_MODEL,
          messages: [{ role: "user", content: prompt }],
          temperature: 0.3,
          response_format: { type: "json_object" },
        }),
      },
    );

    const data = await response.json();
    const content = data.choices?.[0]?.message?.content ?? "{}";
    const parsed = JSON.parse(content);

    if (Array.isArray(parsed.insights) && parsed.insights.length > 0) {
      return parsed.insights;
    }
  } catch (e) {
    console.error("AI insights generation failed:", e);
  }

  return generateBasicInsights(
    transactions,
    totalIncome,
    totalExpense,
    categories,
  );
}

function generateBasicInsights(
  transactions: TransactionRow[],
  totalIncome: number,
  totalExpense: number,
  categories: Record<string, number>,
): Array<{ title: string; description: string }> {
  const insights: Array<{ title: string; description: string }> = [];

  const sorted = Object.entries(categories).sort(([, a], [, b]) => b - a);
  if (sorted.length > 0) {
    const [topCategory, topAmount] = sorted[0];
    const label = CATEGORY_LABELS[topCategory] || topCategory;
    const pct = ((topAmount / totalExpense) * 100).toFixed(0);
    insights.push({
      title: `Maior gasto: ${label}`,
      description: `${pct}% das suas despesas (R$ ${topAmount.toFixed(2)}) foram com ${label}.`,
    });
  }

  if (totalIncome > 0 && totalExpense > 0) {
    const savingsRate =
      ((totalIncome - totalExpense) / totalIncome) * 100;
    insights.push({
      title:
        savingsRate >= 0
          ? "Taxa de poupança"
          : "Atenção: gastos excedem receita",
      description:
        savingsRate >= 0
          ? `Você poupou ${savingsRate.toFixed(0)}% da sua renda neste período.`
          : `Suas despesas superaram a receita em R$ ${Math.abs(totalIncome - totalExpense).toFixed(2)}.`,
    });
  }

  if (transactions.length > 0) {
    insights.push({
      title: "Resumo do período",
      description: `${transactions.length} transações processadas. ${Object.keys(categories).length} categorias identificadas.`,
    });
  }

  return insights;
}
