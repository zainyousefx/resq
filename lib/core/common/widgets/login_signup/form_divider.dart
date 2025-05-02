import 'package:flutter/material.dart';
import 'package:resqtraining/core/utils/helpers/helper_functions.dart';

import '../../../constants/colors.dart';
import '../../../constants/text_strings.dart';
class RFormDivider extends StatelessWidget {
  const RFormDivider({
    super.key,
    required this.dividerText,
  });

  final String dividerText;

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context) ;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(child: Divider(color: dark? RColors.darkGrey: RColors.grey, thickness: 0.5, indent: 60, endIndent: 5,)),
        Text(RTexts.orSignInWith, style: Theme.of(context).textTheme.labelMedium,),
        Flexible(child: Divider(color: dark? RColors.darkGrey: RColors.grey, thickness: 0.5, indent: 5, endIndent: 60,))
      ],
    );
  }
}