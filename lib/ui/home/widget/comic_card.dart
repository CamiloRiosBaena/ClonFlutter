import 'package:flutter/material.dart';
import 'package:webtunian/ui/home/widget/app_colors.dart';
import 'package:webtunian/ui/home/widget/app_sizes.dart';
import 'package:webtunian/ui/home/widget/app_spacing.dart';

class ComicCard extends StatelessWidget {
  final String title;
  final String imgPath;
  final String subtitle;

  const ComicCard({super.key, required this.title, required this.imgPath, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppSizes.comicCardWidth,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.sm),
            child: AspectRatio(
              aspectRatio: 1,
              child: Image.asset(
                imgPath,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: AppSizes.textMedium, 
              fontWeight: FontWeight.w600
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: AppSizes.textSmall, 
              fontWeight: FontWeight.w500, 
              color: AppColors.primary
            ),
          ),
        ],
      ),
    );
  }
}