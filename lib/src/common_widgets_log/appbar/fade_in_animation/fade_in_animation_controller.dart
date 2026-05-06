import 'package:esc/src/features/authentication/screens/role_selection_screen.dart';
import 'package:get/get.dart';

class FadeInAnimationController extends GetxController {
  static FadeInAnimationController get find => Get.find();
  RxBool animate = false.obs;
  Future startSplashAnimation() async {
    await Future.delayed(const Duration(milliseconds: 500));
    animate.value = true;

    await Future.delayed(const Duration(seconds: 3));
    animate.value = false;
    await Future.delayed(const Duration(milliseconds: 2000));
    Get.off(() =>  RoleSelectionScreen()); //WelcomeScreen());
    //Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => const Scaffold(body: Center(child: Text("Welcome Screen")),),),);
  }

  Future startAnimation() async {
    await Future.delayed(const Duration(milliseconds: 500));
    animate.value = true;

    await Future.delayed(const Duration(seconds: 5));
    animate.value = true;
  }
}
