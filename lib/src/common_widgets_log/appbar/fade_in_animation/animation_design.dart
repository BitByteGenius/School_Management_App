import 'package:esc/src/common_widgets_log/appbar/fade_in_animation/fade_in_animation_controller.dart';
import 'package:esc/src/common_widgets_log/appbar/fade_in_animation/fade_in_animation_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TFadeInAnimation extends StatelessWidget {
  TFadeInAnimation({
    super.key,
     this.animate,
    required this.durationInMs,
    required this.child,
  });

  final controller = Get.put(FadeInAnimationController());
  final int durationInMs;
  final TAnimatePosition? animate;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Obx(() => AnimatedPositioned(
          duration: Duration(milliseconds: durationInMs),
          top: controller.animate.value
              ? animate!.topAfter
              : animate!.topBefore,
          left: controller.animate.value
              ? animate!.leftAfter
              : animate!.leftBefore,
          bottom: controller.animate.value
              ? animate!.bottomAfter
              : animate!.bottomBefore,
          right: controller.animate.value
              ? animate!.rightAfter
              : animate!.rightBefore,
          child: AnimatedOpacity(
            duration: Duration(milliseconds: durationInMs),
            opacity: controller.animate.value ? 1 : 0,
            child : child,
            //child: Image(image: AssetImage(TImages.tSplashTopIcon),width: 150,),
          ),
        ));
  }
}
