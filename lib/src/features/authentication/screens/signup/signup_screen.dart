import 'package:esc/src/common_widgets_log/form/form_header_widget.dart';
import 'package:esc/src/features/authentication/screens/signup/Widgets/signup_form_widget.dart';
import 'package:esc/src/utils/constants/image_string.dart';
import 'package:esc/src/utils/constants/sizes.dart';
import 'package:esc/src/utils/constants/text_string.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(TSizes.tDefaultSize),
          child: Column(
            children: [
              FormHeaderWidget(
                image: TImages.tWelcomeScreenImage,
                title: TText.tSignUpTitle,
                subTitle: TText.tSignUpSubTitle,
              ),

             const SignUpFormWidget(),

             Column(
              children: [
                 Text(TText.tOr),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Image(
                        image: AssetImage(TImages.tGoogleLogoImage),
                        width: 20.0,
                      ),
                      label: Text(TText.tSignInWithGoogle.toUpperCase())),
                ),
                TextButton(onPressed:(){} ,
                 child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: TText.tAreadyHaveAnAccount, 
                      style: Theme.of(context).textTheme.bodyLarge),
                      TextSpan(
                        text: TText.tLogin.toUpperCase(),
                        style: TextStyle(color: Theme.of(context).primaryColor),
                      ),
                    ],
                  ),
                 ),),
              ],
             )
            ],
          ),
        ),
      ),
    );
  }
}

