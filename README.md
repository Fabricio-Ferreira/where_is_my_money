# Para Onde Foi Meu Dinheiro?

Micro-SaaS de análise inteligente de gastos. Upload de extratos bancários (CSV/PDF) e receba categorização automática com IA.

## Stack

- **Frontend**: Flutter Web (SPA)
- **Backend**: Supabase (Auth + PostgreSQL + Storage + Edge Functions)
- **State Management**: flutter_bloc
- **Architecture**: Clean Architecture (Feature-first)
- **AI**: OpenAI GPT-3.5 para categorização de transações

## Pré-requisitos

- Flutter SDK >= 3.1.2
- Dart SDK >= 3.1.2
- Conta no [Supabase](https://supabase.com)
- (Opcional) API Key do OpenAI para categorização com IA

## Setup

### 1. Instalar dependências

```bash
flutter pub get
```

### 2. Configurar Supabase

1. Crie um projeto no [Supabase Dashboard](https://app.supabase.com)
2. Execute o SQL de `supabase/migrations/20240101000000_initial_schema.sql` no SQL Editor
3. Copie a URL e Anon Key do projeto

### 3. Configurar variáveis de ambiente

```bash
cp .env.example .env
```

Edite o `.env` com suas credenciais.

### 4. Rodar o projeto

```bash
flutter run -d chrome \
  --dart-define=SUPABASE_URL=https://your-project.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=your-anon-key
```

### 5. Deploy da Edge Function

```bash
supabase functions deploy analyze-extract \
  --project-ref your-project-ref
```

Configure o secret `OPENAI_API_KEY`:
```bash
supabase secrets set OPENAI_API_KEY=sk-...
```

## Estrutura do Projeto

```
lib/
├── core/                  # Código compartilhado
│   ├── constants/         # Constantes da app
│   ├── di/                # Injeção de dependência (GetIt)
│   ├── error/             # Failures e Exceptions
│   ├── network/           # Supabase client
│   ├── router/            # AutoRoute
│   ├── theme/             # Tema e cores
│   ├── usecases/          # Base UseCase
│   └── widgets/           # Widgets compartilhados
├── features/
│   ├── auth/              # Autenticação
│   ├── upload/            # Upload de extratos
│   ├── analysis/          # Análise com IA
│   ├── history/           # Histórico
│   └── profile/           # Perfil do usuário
└── main.dart

supabase/
├── config.toml
├── migrations/            # Schema SQL
└── functions/
    └── analyze-extract/   # Edge Function (Deno/TS)
```

## Planos

| Feature | Free | Pro (R$19,90/mês) |
|---------|------|-------------------|
| Uploads/mês | 3 | Ilimitados |
| Categorização | Básica | IA Avançada |
| Histórico | 30 dias | Completo |
| Exportação | - | PDF/CSV |
| Insights | Básicos | Avançados |

## Licença

Proprietary - All rights reserved.
