import 'package:flutter/material.dart';

import '../../../../../core/constants/images_strings.dart';
import '../../../../../core/constants/sizes.dart';
import '../../../../../core/constants/text_strings.dart';

class RLoginHeader extends StatelessWidget {
  const RLoginHeader({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image(
          height: 130,
          image: AssetImage(dark ? RImages.lightAppLogo : RImages.darkAppLogo),
        ),
        const SizedBox(height: RSizes.sm),
        Text(
          RTexts.loginTitle,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: RSizes.sm),
        Text(
          RTexts.loginSubTitle,
          style: Theme.of(context).textTheme.bodyMedium,
        )
      ],
    );
  }
}
