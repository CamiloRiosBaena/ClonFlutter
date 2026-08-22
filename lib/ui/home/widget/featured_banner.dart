import 'package:flutter/material.dart';
import 'package:webtunian/ui/home/widget/app_colors.dart';
import 'package:webtunian/ui/home/widget/app_sizes.dart';
import 'package:webtunian/ui/home/widget/app_spacing.dart';

class FeaturedBanner extends StatelessWidget {
  const FeaturedBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppSpacing.md),
        child: SizedBox(
          height: AppSizes.bannerHeight,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              _buildBackground(),
              _buildGradient(),
              _buildContent(),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildBackground() {
  return Image.asset(
    'assets/featured.jpg',
    fit: BoxFit.cover,
  );
}

Widget _buildGradient() {
  return const DecoratedBox(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.transparent,
          AppColors.bannerOverlay,
        ],
      ),
    ),
  );
}

Widget _buildContent() {
  return const Padding(
    padding: EdgeInsets.all(AppSpacing.lg),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          'DINER FOR ADAS',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: AppSizes.titleLarge,
            fontWeight: FontWeight.bold,
            color: AppColors.background,
          ),
        ),
        SizedBox(height: AppSpacing.sm),
        Text(
          'Hidden World. Magical Story. Fish Out of Water',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.background,
            fontSize: AppSizes.textMedium,
          ),
        ),
        SizedBox(height: AppSpacing.lg),
        _BannerButtons(),
      ],
    )
  );
}

class _BannerButtons extends StatelessWidget {
  const _BannerButtons();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: FilledButton(
            onPressed: () {},
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.background,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.xs),
              ),
            ),
            child: const Text(
              'Start Reading',
              style: TextStyle(
                color: AppColors.black,
                fontSize: AppSizes.textIntermedium,
              ),
            ),
          ),
        ),
        SizedBox(width: AppSpacing.sm),
        Expanded(
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.xs),
              ),
            ),
            child: const Text(
              '+ Subscribe',
              style: TextStyle(
                color: AppColors.background,
                fontSize: AppSizes.textIntermedium,
              ),
            ),
          ),
        ),
      ],
    );
  }
}