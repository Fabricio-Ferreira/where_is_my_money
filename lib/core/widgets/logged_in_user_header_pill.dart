import 'package:flutter/material.dart';
import 'package:finance_ai/core/theme/app_colors.dart';
import 'package:finance_ai/features/auth/domain/entities/user_entity.dart';

/// Pill bar shown in the header after login (replaces "Entrar").
class LoggedInUserHeaderPill extends StatelessWidget {
  final UserEntity user;
  final VoidCallback onMyAnalysesTap;
  final VoidCallback onStartTap;
  final VoidCallback onSignOut;
  final String creditsLabel;

  const LoggedInUserHeaderPill({
    super.key,
    required this.user,
    required this.onMyAnalysesTap,
    required this.onStartTap,
    required this.onSignOut,
    this.creditsLabel = '— créditos',
  });

  static String _formatGreetingName(String fullName) {
    final String trimmed = fullName.trim();
    if (trimmed.isEmpty) {
      return 'USUÁRIO';
    }
    final String upper = trimmed.toUpperCase();
    if (upper.length <= 16) {
      return upper;
    }
    return '${upper.substring(0, 14)}...';
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color bg = isDark ? const Color(0xFF0F1F1A) : Colors.white;
    final Color borderColor = isDark
        ? const Color(0xFF334155).withValues(alpha: 0.5)
        : const Color(0xFFE2E8F0);
    final TextStyle primaryActionStyle = Theme.of(context)
        .textTheme
        .bodySmall
        ?.copyWith(
          fontWeight: FontWeight.w700,
          color: AppColors.primary,
        ) ??
        const TextStyle(
          fontWeight: FontWeight.w700,
          color: AppColors.primary,
        );
    return Material(
      color: Colors.transparent,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 520),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: borderColor),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.06),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _PillSegment(
                onTap: onMyAnalysesTap,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.bar_chart_rounded,
                      size: 18,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Minhas Análises',
                      style: primaryActionStyle,
                    ),
                  ],
                ),
              ),
              _PillDivider(isDark: isDark),
              _PillSegment(
                child: Text(
                  'Olá, ${_formatGreetingName(user.fullName)}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : const Color(0xFF0F172A),
                      ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              _PillDivider(isDark: isDark),
              _PillSegment(
                child: Text(
                  creditsLabel,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
              ),
              _PillDivider(isDark: isDark),
              _PillSegment(
                onTap: onStartTap,
                child: Text(
                  'Começar',
                  style: primaryActionStyle,
                ),
              ),
              _PillDivider(isDark: isDark),
              _PillSegment(
                onTap: onSignOut,
                child: Text(
                  'Sair',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.error,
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

class _PillDivider extends StatelessWidget {
  final bool isDark;

  const _PillDivider({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: SizedBox(
        height: 18,
        child: VerticalDivider(
          width: 1,
          thickness: 1,
          color: isDark
              ? const Color(0xFF334155).withValues(alpha: 0.6)
              : const Color(0xFFE2E8F0),
        ),
      ),
    );
  }
}

class _PillSegment extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;

  const _PillSegment({
    required this.child,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (onTap == null) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: child,
      );
    }
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: child,
        ),
      ),
    );
  }
}
