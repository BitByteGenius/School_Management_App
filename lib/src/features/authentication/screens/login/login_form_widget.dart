import 'package:esc/src/features/authentication/screens/forget_Password/forget_password_option/forget_password_model_bottom_sheet.dart';
import 'package:esc/src/dashboard_core/admin/screens/dashboard/admin_dashboard.dart';
import 'package:esc/src/utils/constants/sizes.dart';
import 'package:esc/src/utils/constants/text_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        TextFormField(
          decoration: InputDecoration(
            label: Text(TText.tEmail),
            hintText: TText.tEmail,
            prefixIcon: Icon(Icons.person_outline_outlined),
            border: OutlineInputBorder(),
          ),
        ),
        SizedBox(height: TSizes.spaceBtwItems),
        Form(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                decoration: InputDecoration(
                  label: Text(TText.tPassword),
                  hintText: TText.tPassword,
                  prefixIcon: Icon(Icons.lock_outline),
                  border: OutlineInputBorder(),
                  suffixIcon: TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.remove_red_eye_outlined),
                    label: const Text(""),
                  ),
                ),
              ),
              const SizedBox(height: TSizes.spaceBtwItems),

              // ---- Forget Password btn---

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    ForgetPasswordScreen.buildShowModalBottomSheet(context);
                  },
                  child: Text(TText.tForgetPassword),
                ),
              ),
              SizedBox(
                height: TSizes.spaceBtwInputFields,
              ),
              //--- login Btn
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Get.to(() => Dashboard());
                  },
                  child: Text(TText.tLogin.toUpperCase()),
                ),
              ),
            ],
          ),
        ),
      ]),
    );
  }
}
