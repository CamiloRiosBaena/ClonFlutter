import 'package:flutter/material.dart';
import 'package:webtunian/ui/home/widget/app_sizes.dart';
import 'package:webtunian/ui/home/widget/app_spacing.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final bool showArrow;

  const SectionHeader({super.key, required this.title, this.showArrow = true});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.xl,
        AppSpacing.lg,
        AppSpacing.md,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          if (showArrow)
            const Icon(
              Icons.chevron_right,
              size: AppSizes.iconLarge,
            ),
        ],
      ),
    );
  }
}