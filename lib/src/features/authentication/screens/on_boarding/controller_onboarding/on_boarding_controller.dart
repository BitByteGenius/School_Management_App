import 'package:esc/src/features/authentication/screens/on_boarding/models/model_onboarding.dart';
import 'package:esc/src/features/authentication/screens/on_boarding/on_boarding_page_widget.dart';
import 'package:esc/src/utils/constants/colors.dart';
import 'package:esc/src/utils/constants/image_string.dart' show TImages;
import 'package:esc/src/utils/constants/text_string.dart';
import 'package:get/get.dart';
import 'package:liquid_swipe/liquid_swipe.dart';

class OnBoardingController extends GetxController {
  final controller = LiquidController();
  RxInt currentPage = 0.obs;

  final pages = [
    OnBoardingPageWidget(
      model: OnBoardingModel(
        image: TImages.tOnBoardingPage1Image,
        title: TText.tOnBoardingTitle1,
        subtitle: TText.tOnBoardingSubTitle1,
        counterText: TText.tOnBoardingCounter1,
        bgColor: TColors.tOnBoardingPage1Color,
      ),
    ),
    OnBoardingPageWidget(
      model: OnBoardingModel(
        image: TImages.tOnBoardingPage2Image,
        title: TText.tOnBoardingTitle2,
        subtitle: TText.tOnBoardingSubTitle2,
        counterText: TText.tOnBoardingCounter2,
        bgColor: TColors.tOnBoardingPage2Color,
      ),
    ),
    OnBoardingPageWidget(
      model: OnBoardingModel(
        image: TImages.tOnBoardingPage3Image,
        title: TText.tOnBoardingTitle3,
        subtitle: TText.tOnBoardingSubTitle3,
        counterText: TText.tOnBoardingCounter3,
        bgColor: TColors.tOnBoardingPage3Color,
      ),
    ),
  ];

  void skip() => controller.jumpToPage(page: 2);

  void animateToNextSlide() {
    int nextPage = controller.currentPage + 1;
    controller.animateToPage(page: nextPage);
  }

  void onPageChangeCallback(int activePageIndex) {
    currentPage.value = activePageIndex;
  }
}