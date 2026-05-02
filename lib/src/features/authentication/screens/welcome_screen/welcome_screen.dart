import 'package:esc/src/common_widgets_log/appbar/fade_in_animation/animation_design.dart';
import 'package:esc/src/common_widgets_log/appbar/fade_in_animation/fade_in_animation_controller.dart';
import 'package:esc/src/common_widgets_log/appbar/fade_in_animation/fade_in_animation_model.dart';
import 'package:esc/src/features/authentication/screens/login/login_screen.dart';
import 'package:esc/src/features/authentication/screens/signup/signup_screen.dart';
import 'package:esc/src/utils/constants/colors.dart';
import 'package:esc/src/utils/constants/image_string.dart';
import 'package:esc/src/utils/constants/sizes.dart';
import 'package:esc/src/utils/constants/text_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {


    final controller = Get.put(FadeInAnimationController());
    controller.startAnimation();


    var mediaQuery = MediaQuery.of(context);
    var height = mediaQuery.size.height;
    var brightness = mediaQuery.platformBrightness;
    final isDarkMode = brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDarkMode ? TColors.secondary : TColors.primary,
        body: Stack(
          children: [
            TFadeInAnimation(
              durationInMs: 1200,
              animate: TAnimatePosition(
                bottomAfter: 0,
                bottomBefore: -100,
                leftBefore: 0,
                leftAfter: 0,
                topBefore: 0,
                topAfter: 0,
                rightAfter: 0,
                rightBefore: 0,
              ),
              child: Container(
                    child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Image(
                  image: AssetImage(TImages.tWelcomeScreenImage),
                  height: height * 0.6,
                ),
                Column(
                  children: [
                    Text(
                      TText.tWelcomeTitle,
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    Text(
                      TText.tWelcomeSubTitle,
                      style: Theme.of(context).textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    )
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Expanded(
                          child: OutlinedButton(
                              onPressed: () => Get.to(const LoginScreen()),
                              child: Text(TText.tLogin.toUpperCase())
                              )
                              ),
                      SizedBox(
                        width: TSizes.spaceBtwItems,
                      ),
                      Expanded(
                        child: ElevatedButton(
                            onPressed: () => Get.to(const SignupScreen()), child: Text(TText.tSignUp.toUpperCase())),
                      ),
                    ],
                  ),
                )
              ],
                    ),
                  ),
            ),
          ],
        ));
  }
}
