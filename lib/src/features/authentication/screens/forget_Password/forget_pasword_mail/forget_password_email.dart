import 'package:esc/src/common_widgets_log/form/form_header_widget.dart';
import 'package:esc/src/features/authentication/screens/forget_Password/forget_password_otp/otp_screen.dart';
import 'package:esc/src/utils/constants/image_string.dart';
import 'package:esc/src/utils/constants/sizes.dart';
import 'package:esc/src/utils/constants/text_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgetPasswordMailScreen extends StatelessWidget {
  const ForgetPasswordMailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(TSizes.tDefaultSize),
            child: Column(
              children: [
                const SizedBox(height: TSizes.tDefaultSize * 4),
                FormHeaderWidget(
                  image: TImages.tForgetPasswordImage,
                  title: TText.tForgetPassword,
                  subTitle: TText.tForgetEmailSubTitle,
                  textAlign: TextAlign.center,
                ),
                SizedBox(
                  height: TSizes.spaceBtwSections,
                ),
                Form(
                    child: Column(
                  children: [
                    TextFormField(
                      decoration: InputDecoration(
                        label: Text(TText.tEmail),
                        hintText: TText.tEmail,
                        prefixIcon: Icon(Icons.mail_outline_rounded),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(
                      height: TSizes.spaceBtwSections,
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                          onPressed: () {
                            Get.to(() => OtpScreen());
                          },
                          child: Text("Next")),
                    )
                  ],
                )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
