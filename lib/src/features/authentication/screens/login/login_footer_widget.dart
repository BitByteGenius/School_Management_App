import 'package:esc/src/utils/constants/image_string.dart';
import 'package:esc/src/utils/constants/sizes.dart';
import 'package:esc/src/utils/constants/text_string.dart';
import 'package:flutter/material.dart';


class LoginFooterWidget extends StatelessWidget {
  const LoginFooterWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(TText.tOr),
        const SizedBox(height: TSizes.spaceBtwItems,),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            icon: Image(image: AssetImage(TImages.tGoogleLogoImage), width: TSizes.lg,),
            label: Text(TText.tSignInWithGoogle),
            onPressed: () {},
          ),
        ),
        const SizedBox(height: TSizes.spaceBtwInputFields,),
        TextButton(
          onPressed: () {},
          child: Text.rich(
            TextSpan(
              text: TText.tDontHaveAnAccount,
              style: Theme.of(context).textTheme.bodyLarge,
              
              children: [
                TextSpan( text: TText.tSignUp,
                 style: TextStyle(color: Colors.blue),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

