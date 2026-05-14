import 'package:esc/src/common_widgets_log/appbar/fade_in_animation/animation_design.dart';
import 'package:esc/src/common_widgets_log/appbar/fade_in_animation/fade_in_animation_controller.dart';
import 'package:esc/src/common_widgets_log/appbar/fade_in_animation/fade_in_animation_model.dart';
import 'package:esc/src/utils/constants/image_string.dart';
import 'package:esc/src/utils/constants/sizes.dart';
import 'package:esc/src/utils/constants/text_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FadeInAnimationController());
    controller.startSplashAnimation();

    return Scaffold(
      body: Stack(
        children: [
          //--- Yellow Circle ---
          TFadeInAnimation(
            durationInMs: 1600,
            animate: TAnimatePosition(
             // topBefore: 30,
              topAfter: -30,
              leftBefore: -30,
              leftAfter: -50,
            ),
            child: const Image(
              image: AssetImage(TImages.tSplashTopIcon),
              width: 150,
            ),
          ),

          //---- App Name and Tagline ---

          TFadeInAnimation(
            durationInMs: 2000,
            animate: TAnimatePosition(
              topBefore: 30,
              topAfter: 100,
              leftBefore: 30,
              leftAfter: 23,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  TText.tAppName,
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(  fontSize: 25,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              color: Colors.black,
              shadows: const [
                Shadow(
                  blurRadius: 12,
                  color: Colors.black26,
                  offset: Offset(2, 4),
                ),
              ],
            ),
                ),
                Text(
                  TText.tAppTagLine,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
          ),

          //---- Splash Screen Image ----
          /*TFadeInAnimation(
            durationInMs: 2400,
            animate: TAnimatePosition(
              bottomBefore: 0,
              bottomAfter: 100,
            ),
            child: const Image(
              image: AssetImage(TImages.tSplashImage),
            ),
          ),*/

            TFadeInAnimation(
  durationInMs: 2400,
  animate: TAnimatePosition(
    topBefore: 300,
    topAfter: 220,
    leftBefore: 0,
    leftAfter: 0,
    rightBefore: 0,
    rightAfter: 0,
  ),
  child: const Image(
    image: AssetImage(TImages.tSplashImage),
    width: 250,
  ),
),
          

          //---- Green Circle ----
          TFadeInAnimation(
            durationInMs: 2400,
            animate: TAnimatePosition(
              bottomBefore: -50,
              bottomAfter: 50,
              rightBefore: TSizes.tDefaultSize,
              rightAfter: TSizes.tDefaultSize,
            ),
            child: Container(
              width: TSizes.tSplashContainerSize,
              height: TSizes.tSplashContainerSize,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: const Color.fromARGB(255, 138, 244, 46),
              ),
            ),
          ),
        ],
      ),
    );
  }
}