import 'package:esc/src/utils/constants/sizes.dart';
import 'package:esc/src/utils/constants/text_string.dart';
import 'package:flutter/material.dart';

class SignUpFormWidget extends StatelessWidget {
  const SignUpFormWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
          vertical: TSizes.spaceBtwItems),
      child: Form(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              decoration: InputDecoration(
                label: Text(TText.tFullName),
                prefixIcon: Icon(Icons.person_outline_outlined),
                border: OutlineInputBorder(),
              ),
            ),
             const  SizedBox(height: TSizes.inputFieldRadius),
            TextFormField(
              decoration: InputDecoration(
                label: Text(TText.tEmail),
                prefixIcon: Icon(Icons.email_outlined),
                border: OutlineInputBorder(),
              ),
            ),
    
           const SizedBox(height: TSizes.inputFieldRadius),
            TextFormField(
              decoration: InputDecoration(
                label: Text(TText.tPhoneNo),
                prefixIcon: Icon(Icons.phone_outlined),
                border: OutlineInputBorder(),
              ),
            ),
           const SizedBox(height: TSizes.inputFieldRadius),
            TextFormField(
              decoration: InputDecoration(
                label: Text(TText.tPassword),
                prefixIcon: Icon(Icons.fingerprint),
                border: OutlineInputBorder(),
              ),
            ),
    
            const SizedBox(height: TSizes.spaceBtwSections),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(onPressed: (){},
               child:  Text(TText.tSignUp.toUpperCase()),
               ),
            )
          ],
        ),
      ),
    );
  }
}