import 'package:esc/src/utils/constants/colors.dart';
import 'package:esc/src/utils/constants/sizes.dart';
import 'package:esc/src/utils/constants/text_string.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:google_fonts/google_fonts.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(TSizes.tDefaultSize),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(TText.tOtpTitle,
                style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.bold,
                  fontSize: 80,
                )),
            Text(
              TText.tOtpSubTitle.toUpperCase(),
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: TSizes.spaceBtwSections),
            Text(
              TText.tOtpMessage + " rahulsingh.resume02@gmail.com",
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: TSizes.spaceBtwItems,
            ),
            OtpTextField(
              numberOfFields: 6,
              fillColor: TColors.grey,
              filled: true,
              borderRadius: BorderRadius.circular(8),
              onSubmit: (code) {
                print("OTP is => $code");
              },
            ),
            const SizedBox(height: TSizes.spaceBtwItems),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(onPressed: (){},
               child: Text(TText.tNext),),
            )
          ],
        ),
      ),
    );
  }
}
