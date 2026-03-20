import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:finance_ai/core/di/injection.dart';
import 'package:finance_ai/core/theme/app_colors.dart';
import 'package:finance_ai/core/widgets/app_footer.dart';
import 'package:finance_ai/core/widgets/app_header.dart';
import 'package:finance_ai/features/analysis/presentation/pages/dashboard_page.dart';
import 'package:finance_ai/features/auth/presentation/pages/login_page.dart';
import 'package:finance_ai/features/upload/presentation/bloc/upload_bloc.dart';
import 'package:finance_ai/features/upload/presentation/bloc/upload_event.dart';
import 'package:finance_ai/features/upload/presentation/bloc/upload_state.dart';
import 'package:finance_ai/features/upload/presentation/widgets/drop_zone_widget.dart';
import 'package:finance_ai/features/upload/presentation/widgets/file_preview_widget.dart';

class UploadPage extends StatelessWidget {
  const UploadPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<UploadBloc>(),
      child: BlocListener<UploadBloc, UploadState>(
        listener: (BuildContext context, UploadState state) {
          state.maybeMap(
            uploaded: (uploadedState) {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      DashboardPage(uploadId: uploadedState.upload.id),
                ),
              );
            },
            orElse: () {},
          );
        },
        child: Scaffold(
          body: Column(
            children: [
              const AppHeader(showLoginButton: true),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: const [_UploadSection(), AppFooter()],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _UploadSection extends StatelessWidget {
  const _UploadSection();

  Future<void> _handleFileSelected(
    BuildContext context,
    String fileName,
    Uint8List fileBytes,
    String fileType,
  ) async {
    final isAuthenticated =
        getIt<SupabaseClient>().auth.currentUser != null;
    if (!isAuthenticated) {
      final didLogin = await Navigator.of(context).push<bool>(
        MaterialPageRoute<bool>(builder: (_) => const LoginPage()),
      );
      if (didLogin != true || !context.mounted) return;
    }
    if (context.mounted) {
      context.read<UploadBloc>().add(
            UploadEvent.selectFile(
              fileName: fileName,
              fileBytes: fileBytes,
              fileType: fileType,
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final padding = width > 600 ? 24.0 : 16.0;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: padding, vertical: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 896),
          child: Column(
            children: [
              const SizedBox(height: 24),
              Text('💸', style: Theme.of(context).textTheme.displayMedium),
              const SizedBox(height: 16),
              Text(
                'Análise de Gastos Inteligente',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      fontSize: width > 600 ? 36 : 28,
                    ),
              ),
              const SizedBox(height: 16),
              Text(
                'Envie seu extrato (CSV, PDF ou OFX) e descubra '
                'para onde seu dinheiro está indo com nossa '
                'inteligência artificial.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 32),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 12,
                runSpacing: 12,
                children: [
                  _FeatureChip(
                    emoji: '📊',
                    label: 'Gráficos Visuais',
                    isDark: isDark,
                  ),
                  _FeatureChip(
                    emoji: '🏷️',
                    label: 'Categorização Automática',
                    isDark: isDark,
                  ),
                  _FeatureChip(
                    emoji: '💡',
                    label: 'Conselhos Financeiros',
                    isDark: isDark,
                  ),
                ],
              ),
              const SizedBox(height: 48),
              BlocBuilder<UploadBloc, UploadState>(
                builder: (context, state) {
                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF064E3B).withValues(alpha: 0.2)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.05),
                          blurRadius: 32,
                          offset: const Offset(0, 8),
                        ),
                      ],
                      border: Border.all(
                        color: isDark
                            ? const Color(0xFF047857).withValues(alpha: 0.3)
                            : Colors.white,
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: double.infinity,
                          height: width > 600 ? 320 : 280,
                          child: state.maybeMap(
                            fileSelected: (s) => FilePreviewWidget(
                            fileName: s.fileName,
                            fileType: s.fileType,
                            onRemove: () {
                              context.read<UploadBloc>().add(
                                    const UploadEvent.clearFile(),
                                  );
                            },
                          ),
                          uploading: (s) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 48),
                            child: Column(
                              children: [
                                const CircularProgressIndicator(
                                  color: AppColors.primary,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Enviando ${s.fileName}...',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                            orElse: () => DropZoneWidget(
                              onFileSelected: (name, bytes, type) {
                                _handleFileSelected(
                                  context,
                                  name,
                                  bytes,
                                  type,
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        Builder(
                          builder: (context) {
                            final uploadState =
                                context.watch<UploadBloc>().state;
                            final isFileSelected = uploadState.maybeMap(
                              fileSelected: (_) => true,
                              orElse: () => false,
                            );
                            final isUploading = uploadState.maybeMap(
                              uploading: (_) => true,
                              orElse: () => false,
                            );
                            return SizedBox(
                              width: double.infinity,
                              height: 56,
                              child: ElevatedButton(
                                onPressed: isFileSelected && !isUploading
                                    ? () {
                                        context.read<UploadBloc>().add(
                                              const UploadEvent.uploadFile(),
                                            );
                                      }
                                    : null,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.accent,
                                  disabledBackgroundColor:
                                      AppColors.accent.withValues(alpha: 0.4),
                                  foregroundColor: Colors.white,
                                  disabledForegroundColor: Colors.white70,
                                  elevation: 8,
                                  shadowColor:
                                      AppColors.accent.withValues(alpha: 0.3),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.analytics_outlined,
                                      size: 22,
                                      color: isFileSelected && !isUploading
                                          ? Colors.white
                                          : Colors.white70,
                                    ),
                                    const SizedBox(width: 12),
                                    const Text('Analisar agora'),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
              BlocBuilder<UploadBloc, UploadState>(
                builder: (BuildContext context, UploadState state) {
                  return state.maybeMap(
                    error: (errorState) => Padding(
                      padding: const EdgeInsets.only(top: 16),
                      child: SelectableText.rich(
                        TextSpan(
                          text: 'Erro: ${errorState.failure.message}',
                          style: const TextStyle(color: AppColors.error),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    orElse: () => const SizedBox.shrink(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureChip extends StatelessWidget {
  final String emoji;
  final String label;
  final bool isDark;

  const _FeatureChip({
    required this.emoji,
    required this.label,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF064E3B).withValues(alpha: 0.4)
            : Colors.white.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            emoji,
            style: GoogleFonts.notoColorEmoji(
              textStyle: const TextStyle(fontSize: 18),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
          ),
        ],
      ),
    );
  }
}
