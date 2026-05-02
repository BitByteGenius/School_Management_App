import 'package:esc/src/features/authentication/screens/forget_Password/forget_password_option/forget_password_model_bottom_sheet.dart';
import 'package:esc/src/features/controllers/login_controller.dart';
import 'package:esc/src/utils/constants/sizes.dart';
import 'package:esc/src/utils/constants/text_string.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginForm extends StatelessWidget {
  LoginForm({
    super.key,
  });
   
   // Role Controller
   //final RoleController controller = Get.put(RoleController());
   


  // Controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  //  GetX Controller
  final loginController = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

        //-- Email----------------
        TextFormField(
          controller: emailController,
          decoration: InputDecoration(
            label: Text(TText.tEmail),
            hintText: TText.tEmail,
            prefixIcon: Icon(Icons.person_outline_outlined),
            border: OutlineInputBorder(),
          ),
        ),

        //-----Role------------------------
        SizedBox(height: TSizes.spaceBtwItems),
        /*Obx(() => DropdownButtonFormField<String>(
      value: controller.selectedRole.value.isEmpty
          ? null
          : controller.selectedRole.value,
      decoration: InputDecoration(
        labelText: TText.tRole,
        hintText: TText.tRole,
        prefixIcon: Icon(Icons.theater_comedy_sharp),
        border: OutlineInputBorder(),
      ),
      items: controller.roles.map((role) {
        return DropdownMenuItem(
          value: role,
          child: Text(role),
        );
      }).toList(),
      onChanged: (value) {
        controller.selectedRole.value = value!;
      },
      )),*/

        //----- Pasword--------------
        SizedBox(height: TSizes.spaceBtwItems),
        Form(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: passwordController,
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
                child: Obx(
                  () => loginController.isLoading.value
                      ? Center(child: CircularProgressIndicator())
                      : OutlinedButton(
                          onPressed: () {
                            loginController.login(
                              emailController.text.trim(),
                              passwordController.text.trim());
                          },
                          child: Text(TText.tLogin.toUpperCase()),
                        ),
                ),
              ),
            ],
          ),
        ),
      ]),
    );
  }
}
