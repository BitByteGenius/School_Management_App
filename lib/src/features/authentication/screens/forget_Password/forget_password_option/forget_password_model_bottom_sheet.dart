import 'package:esc/src/features/authentication/screens/forget_Password/forget_password_option/forget_password_btn_widget.dart';
import 'package:esc/src/features/authentication/screens/forget_Password/forget_password_phone/forget_password_phone.dart';
import 'package:esc/src/features/authentication/screens/forget_Password/forget_pasword_mail/forget_password_email.dart';
import 'package:esc/src/utils/constants/sizes.dart';
import 'package:esc/src/utils/constants/text_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgetPasswordScreen {
  static Future<dynamic> buildShowModalBottomSheet(BuildContext context) {
    return showModalBottomSheet(
        context: context,
        builder: (context) => Container(
              padding: const EdgeInsets.all(TSizes.tDefaultSize),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    TText.tForgetPasswordTitle,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Text(
                    TText.tForgetPasswordSubTitle,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(
                    height: TSizes.spaceBtwSections,
                  ),
                  ForgetPasswordBtnWidget(
                    btnIcon: Icons.email_outlined,
                    title: TText.tEmail,
                    subTitle: TText.tResetViaEmail,
                    onTap: () {
                      Navigator.pop(context);
                      Get.to(() => ForgetPasswordMailScreen());
                    },
                  ),
                  SizedBox(
                    height: TSizes.spaceBtwItems,
                  ),
                  ForgetPasswordBtnWidget(
                    btnIcon: Icons.mobile_friendly,
                    title: TText.tPhoneNo,
                    subTitle: TText.tResetViaPhone,
                    onTap: () {
                      Navigator.pop(context);
                      Get.to(() => ForgetPasswordPhoneScreen());
                    },
                  ),
                ],
              ),
            ));
  }
}
