import 'package:flutter/material.dart';
import 'package:finance_ai/core/theme/app_colors.dart';

class SummaryCard extends StatelessWidget {
  final String label;
  final String value;
  final String? variationBadge;
  final bool isVariationPositive;
  final String? subtext;
  final bool isHighlighted;

  const SummaryCard({
    super.key,
    required this.label,
    required this.value,
    this.variationBadge,
    this.isVariationPositive = true,
    this.subtext,
    this.isHighlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final padding = width > 600 ? 32.0 : 20.0;
    final cardColor = isDark ? const Color(0xFF1E293B) : Colors.white;
    final borderColor = isHighlighted
        ? AppColors.primary.withValues(alpha: 0.2)
        : (isDark ? const Color(0xFF334155) : const Color(0xFFF1F5F9));
    final valueColor = isHighlighted ? AppColors.primary : (isDark ? Colors.white : const Color(0xFF1E293B));
    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
        boxShadow: isHighlighted
            ? [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
              ),
              if (variationBadge != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: isVariationPositive
                        ? AppColors.success.withValues(alpha: 0.15)
                        : AppColors.error.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    variationBadge!,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: isVariationPositive
                              ? AppColors.success
                              : AppColors.error,
                        ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: valueColor,
                  fontSize: width > 600 ? null : 22,
                ),
          ),
          if (subtext != null) ...[
            const SizedBox(height: 4),
            Text(
              subtext!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
          ],
        ],
      ),
    );
  }
}
