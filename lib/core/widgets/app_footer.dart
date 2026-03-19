import 'package:flutter/material.dart';
import 'package:finance_ai/core/theme/app_colors.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final padding = width > 600 ? 24.0 : 16.0;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: padding, vertical: 24),
      child: Column(
        children: [
          const _SecurityBadgesRow(),
          const SizedBox(height: 48),
          const _CopyrightRow(),
        ],
      ),
    );
  }
}

class _SecurityBadgesRow extends StatelessWidget {
  const _SecurityBadgesRow();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 600;
        return isWide
            ? const Row(
                children: [
                  Expanded(
                    child: _SecurityBadge(
                      icon: Icons.lock,
                      title: 'Criptografia de ponta',
                      description:
                          'Seus dados bancários estão protegidos com '
                          'segurança de nível bancário.',
                    ),
                  ),
                  SizedBox(width: 24),
                  Expanded(
                    child: _SecurityBadge(
                      icon: Icons.shield,
                      title: 'Privacidade total',
                      description:
                          'Nós nunca compartilhamos ou vendemos seus '
                          'dados para terceiros.',
                    ),
                  ),
                  SizedBox(width: 24),
                  Expanded(
                    child: _SecurityBadge(
                      icon: Icons.verified_user,
                      title: 'Conformidade LGPD',
                      description:
                          'Processamento de dados totalmente adequado '
                          'às normas brasileiras.',
                    ),
                  ),
                ],
              )
            : const Column(
                children: [
                  _SecurityBadge(
                    icon: Icons.lock,
                    title: 'Criptografia de ponta',
                    description:
                        'Seus dados bancários estão protegidos com '
                        'segurança de nível bancário.',
                  ),
                  SizedBox(height: 16),
                  _SecurityBadge(
                    icon: Icons.shield,
                    title: 'Privacidade total',
                    description:
                        'Nós nunca compartilhamos ou vendemos seus '
                        'dados para terceiros.',
                  ),
                  SizedBox(height: 16),
                  _SecurityBadge(
                    icon: Icons.verified_user,
                    title: 'Conformidade LGPD',
                    description:
                        'Processamento de dados totalmente adequado '
                        'às normas brasileiras.',
                  ),
                ],
              );
      },
    );
  }
}

class _CopyrightRow extends StatelessWidget {
  const _CopyrightRow();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isColumn = width < 500;
    return isColumn
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '© 2026 Tialá Digital. Todos os direitos reservados.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
              const SizedBox(height: 16),
              _buildLinks(context),
            ],
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '© 2026 Tialá Digital. Todos os direitos reservados.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
              _buildLinks(context),
            ],
          );
  }

  Widget _buildLinks(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary,
              ),
              child: const Text('Termos de Uso'),
            ),
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary,
              ),
              child: const Text('Privacidade'),
            ),
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary,
              ),
              child: const Text('Ajuda'),
            ),
          ],
        );
  }
}

class _SecurityBadge extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _SecurityBadge({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF064E3B).withValues(alpha: 0.3)
            : Colors.white.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark
              ? const Color(0xFF047857).withValues(alpha: 0.2)
              : Colors.white.withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.primary.withValues(alpha: 0.3)
                  : AppColors.primaryLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white
                            : const Color(0xFF1E293B),
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                        height: 1.4,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
