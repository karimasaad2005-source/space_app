import 'package:flutter/material.dart';
import '../consts/app_assets.dart';
import '../consts/app_colors.dart';
import '../consts/app_strings.dart';
class TitleWidget extends StatelessWidget {
  const TitleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  Stack(
      children: [
        Image.asset(AppAssets.appBarImage),
        Positioned.fill(
          child: Container(


              padding: const EdgeInsets.all( 16.0),
              decoration: BoxDecoration(gradient: LinearGradient(colors: [
                AppColors.black,
                AppColors.black.withValues(alpha: 0.5),
                Colors.transparent,
              ],begin: Alignment.bottomCenter,end: Alignment.topCenter),),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppStrings.explore,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                  ),
                  Text(
                    AppStrings.homeTitleQuestion,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

      ],
    );
  }
}
