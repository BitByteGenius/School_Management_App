import 'package:esc/src/features/authentication/screens/on_boarding/models/model_onboarding.dart';
import 'package:esc/src/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class OnBoardingPageWidget extends StatelessWidget {
  const OnBoardingPageWidget({
    super.key,
    required this.model,
  });

  final OnBoardingModel model;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      padding: const EdgeInsets.all(TSizes.tDefaultSize),
      color: model.bgColor,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Image(image: AssetImage(model.image), height: size.height * 0.4,),
        SizedBox(height: TSizes.spaceBtwItems,),
        Column(
          children: [
            Text(model.title, style: Theme.of(context).textTheme.headlineMedium,),
              SizedBox(height: TSizes.spaceBtwItems,),
            Text(model.subtitle, textAlign: TextAlign.center,),
          ],
        ),
        SizedBox(height: TSizes.spaceBtwItems,),
        Text(model.counterText, style: Theme.of(context).textTheme.bodyLarge),
        SizedBox(height: 50),
      ],
    ),);
  }
}