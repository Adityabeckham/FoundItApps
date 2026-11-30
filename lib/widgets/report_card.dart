import 'package:flutter/material.dart';

import 'package:foundit/models/item_report.dart';
import 'package:foundit/theme/app_colors.dart';
import 'package:foundit/theme/app_spacing.dart';
import 'package:foundit/theme/app_text_styles.dart';
import 'package:foundit/widgets/status_badge.dart';

/// Kartu ringkas satu laporan barang untuk katalog dashboard.
class ReportCard extends StatelessWidget {
  const ReportCard({super.key, required this.report, this.onTap});

  final ItemReport report;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.s12),
        decoration: BoxDecoration(
          color: AppColors.bgSurface,
          borderRadius: AppRadius.xlAll,
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: AppRadius.lgAll,
                child: Container(
                width: 72,
                height: 72,
                color: report.thumbBackground,
                child: _reportImage(report.imageAsset),
              ),
            ),
            const SizedBox(width: AppSpacing.s12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      StatusBadge(isLost: report.isLost),
                      const SizedBox(width: AppSpacing.s8),
                      Text(
                        report.displayTime,
                        style: AppTextStyles.caption10,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s6),
                  Text(
                    report.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.titleM14,
                  ),
                  const SizedBox(height: AppSpacing.s4),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 13,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 3),
                      Expanded(
                        child: Text(
                          report.location,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.bodyS12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.s4),
            const Icon(
              Icons.chevron_right_rounded,
              size: 22,
              color: AppColors.iconMuted,
            ),
          ],
        ),
      ),
    );
  }

  Widget _reportImage(String src) {
    final bool isNetwork =
        src.startsWith('http://') || src.startsWith('https://');
    if (isNetwork) {
      return Image.network(
        src,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return const Center(
            child: SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        },
        errorBuilder: (context, error, stack) => const Center(
          child: Icon(
            Icons.broken_image_rounded,
            size: 24,
            color: AppColors.textMuted,
          ),
        ),
      );
    }
    return Image.asset(
      src,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stack) => const Center(
        child: Icon(
          Icons.broken_image_rounded,
          size: 24,
          color: AppColors.textMuted,
        ),
      ),
    );
  }
}

