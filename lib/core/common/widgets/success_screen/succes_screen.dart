import 'package:flutter/material.dart';
import 'package:resqtraining/core/common/styles/spacing_styles.dart';
import '../../../constants/sizes.dart';
import '../../../constants/text_strings.dart';
import '../../../utils/helpers/helper_functions.dart';

class SuccesScreen extends StatelessWidget {
  const SuccesScreen(
      {super.key,
      required this.image,
      required this.title,
      required this.subTitle,
      required this.onPressed});

  @override
  final String image, title, subTitle;
  final VoidCallback onPressed;

  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: RSpacingStyles.paddingWithAppBarHeight * 2,
          child: Column(
            children: [
              Image(
                  image: AssetImage(image),
                  width: RHelperFunctions.screenWidth() * 0.6),
              const SizedBox(height: RSizes.spaceBtwSections),

              /// Title and SubTitle
              Text(title,
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center),
              const SizedBox(height: RSizes.spaceBtwItems),
              Text(subTitle,
                  style: Theme.of(context).textTheme.labelMedium,
                  textAlign: TextAlign.center),
              const SizedBox(height: RSizes.spaceBtwSections),

              ///button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                    onPressed: onPressed, child: const Text(RTexts.RContinue)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
