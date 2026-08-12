import 'package:flutter/material.dart';
import 'package:space_app/consts/app_assets.dart';
import 'package:space_app/consts/app_colors.dart';
import 'package:space_app/consts/app_strings.dart';
import 'package:space_app/screens/home_screen.dart';

class LoginScreen extends StatelessWidget {
  static const String routeName = "LoginScreen";
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            Image.asset(
              AppAssets.loginImage,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Center(
                  child: Row(
                    children: [
                      Expanded(
                        child: FittedBox(
                          child: Text(
                            AppStrings.exploreTheUniverse,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 48,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                      Spacer(),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, HomeScreen.routeName);
                  },
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(AppStrings.explore),
                      Icon(Icons.arrow_forward),

                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
