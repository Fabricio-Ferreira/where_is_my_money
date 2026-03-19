import 'package:flutter/material.dart';
import 'package:finance_ai/core/theme/app_colors.dart';

class FilePreviewWidget extends StatelessWidget {
  final String fileName;
  final String fileType;
  final VoidCallback onRemove;

  const FilePreviewWidget({
    super.key,
    required this.fileName,
    required this.fileType,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final String normalizedFileType = fileType.toLowerCase();
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              switch (normalizedFileType) {
                'pdf' => Icons.picture_as_pdf,
                'ofx' => Icons.account_balance,
                _ => Icons.table_chart,
              },
              color: AppColors.primary,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fileName,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  normalizedFileType.toUpperCase(),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onRemove,
            icon: const Icon(Icons.close, size: 20),
            color: AppColors.textSecondary,
          ),
        ],
      ),
    );
  }
}
