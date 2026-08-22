import 'package:flutter/material.dart';
import 'package:webtunian/ui/home/widget/app_sizes.dart';
import 'package:webtunian/ui/home/widget/app_spacing.dart';
import 'package:webtunian/ui/home/widget/comic_card.dart';

class ContinueReadingList extends StatelessWidget {
  const ContinueReadingList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.continueReadingHeight,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
        ),
        children: [
          ComicCard(
            imgPath: 'assets/comic1.jpg',
            title: 'Rebirth: Monarc',
            subtitle: '6 more free episodes',
          ),
          SizedBox(width: AppSpacing.md),
          ComicCard(
            imgPath: 'assets/comic2.jpg',
            title: 'Uriah',
            subtitle: 'Watch ads to unlock',
          ),
          SizedBox(width: AppSpacing.md),
          ComicCard(
            imgPath: 'assets/comic3.jpg',
            title: 'unOrdinary',
            subtitle: '3 more episodes',
          ),
          SizedBox(width: AppSpacing.md),
          ComicCard(
            imgPath: 'assets/comic4.jpg',
            title: 'Jungle Juice',
            subtitle: '4 more episodes',
          ),
          // Add your comic cards here
        ]
      ),
    );
  }
}