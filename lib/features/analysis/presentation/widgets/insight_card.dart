import 'package:flutter/material.dart';
import 'package:finance_ai/core/theme/app_colors.dart';

enum InsightTag { warning, optimization, info }

class InsightCard extends StatelessWidget {
  final String title;
  final String description;
  final String? imageUrl;
  final InsightTag tag;
  final VoidCallback? onTap;

  const InsightCard({
    super.key,
    required this.title,
    required this.description,
    this.imageUrl,
    this.tag = InsightTag.info,
    this.onTap,
  });

  Color get _tagColor {
    switch (tag) {
      case InsightTag.warning:
        return AppColors.accent;
      case InsightTag.optimization:
        return AppColors.primary;
      case InsightTag.info:
        return AppColors.info;
    }
  }

  String get _tagLabel {
    switch (tag) {
      case InsightTag.warning:
        return 'WARNING';
      case InsightTag.optimization:
        return 'OPTIMIZATION';
      case InsightTag.info:
        return 'INFO';
    }
  }

  Color get _placeholderColor {
    switch (tag) {
      case InsightTag.warning:
        return AppColors.error.withValues(alpha: 0.15);
      case InsightTag.optimization:
        return AppColors.primary.withValues(alpha: 0.15);
      case InsightTag.info:
        return AppColors.info.withValues(alpha: 0.15);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final isCompact = width < 400;
    final thumbnailSize = isCompact ? 64.0 : 96.0;
    final padding = isCompact ? 12.0 : 20.0;
    final cardColor = isDark ? const Color(0xFF1E293B) : Colors.white;
    final borderColor = isDark ? const Color(0xFF334155) : const Color(0xFFF1F5F9);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: EdgeInsets.all(padding),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: thumbnailSize,
                height: thumbnailSize,
                decoration: BoxDecoration(
                  color: _placeholderColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                clipBehavior: Clip.antiAlias,
                child: imageUrl != null
                    ? Image.network(
                        imageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Icon(
                          Icons.lightbulb_outline,
                          size: thumbnailSize * 0.4,
                          color: _tagColor,
                        ),
                      )
                    : Icon(
                        Icons.auto_awesome,
                        size: thumbnailSize * 0.4,
                        color: _tagColor,
                      ),
              ),
              SizedBox(width: isCompact ? 12 : 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: isDark ? Colors.white : const Color(0xFF1E293B),
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                            height: 1.5,
                          ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _tagColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        _tagLabel,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: _tagColor,
                              letterSpacing: 0.5,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
