import 'package:esc/src/utils/constants/image_string.dart';
import 'package:esc/src/utils/constants/text_string.dart';
import 'package:flutter/material.dart';

class LoginHeaderWidget extends StatelessWidget {
  const LoginHeaderWidget({
    super.key,
    required this.size,
  });

  final Size size;

  @override
  Widget build(BuildContext context) {
        final size = MediaQuery.of(context).size;
    return Column(
      children: [
        Image(image: AssetImage(TImages.tWelcomeScreenImage), height: size.height * 0.2,),
      Text(
      TText.tLoginTitle,
      style: Theme.of(context).textTheme.headlineLarge,
    ),
    Text(
      TText.tLoginSubTitle,
      style: Theme.of(context).textTheme.titleMedium,
    ),
      ],
    );
  }
}

