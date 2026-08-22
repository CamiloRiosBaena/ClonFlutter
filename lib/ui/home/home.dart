import 'package:flutter/material.dart';
import 'package:webtunian/ui/home/widget/app_colors.dart';
import 'package:webtunian/ui/home/widget/app_spacing.dart';
import 'package:webtunian/ui/home/widget/continue_reading_list.dart';
import 'package:webtunian/ui/home/widget/featured_banner.dart';
import 'package:webtunian/ui/home/widget/section_header.dart';

class Home extends StatelessWidget {
  const Home({super.key});

   @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        surfaceTintColor: AppColors.background,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: Image.asset('assets/logo.jpg'),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FeaturedBanner(),

            SectionHeader(
              title: 'Continue Reading'
            ),

            ContinueReadingList(),
            
            SectionHeader(
              title: 'Top Picks for You',
              showArrow: false,
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.background, 
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.navigationInactive,
        elevation: 0,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'HOME',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_library_outlined),
            label: 'WATCH',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'SEARCH',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_awesome_mosaic_outlined),
            label: 'CANVAS',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'MY',
          ),
        ],
      )
    );
  }
}

