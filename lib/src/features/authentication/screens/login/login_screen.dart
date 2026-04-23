import 'package:esc/src/features/authentication/screens/login/login_footer_widget.dart';
import 'package:esc/src/features/authentication/screens/login/login_form_widget.dart';
import 'package:esc/src/features/authentication/screens/login/login_header_widget.dart';
import 'package:esc/src/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
            child: Container(
          padding: const EdgeInsets.all(TSizes.tDefaultSize),
          child: Column(
            children: [

              //-----Section 1-----
              LoginHeaderWidget(size: size),
              
              SizedBox(height: TSizes.spaceBtwSections,),

              //-----Section 2-----

              const LoginForm(),
              SizedBox(height: TSizes.spaceBtwItems,),

              //-----Section 3-----

              LoginFooterWidget()
            ],
          ),
        )),
      ),
    );
  }
}

