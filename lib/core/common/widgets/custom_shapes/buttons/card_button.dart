import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resqtraining/core/constants/colors.dart';

import '../../../../utils/helpers/helper_functions.dart';

class RCardButton extends StatelessWidget {
  const RCardButton({
    super.key,
    required this.title,
    required this.onTap,
  });

  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    final width = RHelperFunctions.screenWidth();

    /// responsive  sizes based on screen width
    final horizontalPadding = width * 0.04;
    final verticalPadding = width * 0.03;
    final iconSize = width * 0.04;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: width * 0.45,
        padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding, vertical: verticalPadding),
        decoration: BoxDecoration(
          color: dark ? RColors.darkContainer : RColors.lightContainer,
          borderRadius: BorderRadius.circular(12),
          boxShadow: dark
              ? [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.03),
                    blurRadius: 4,
                    spreadRadius: 1,
                    offset: const Offset(0, 1),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    spreadRadius: 1,
                    offset: const Offset(0, 6),
                  ),
                ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium!
                  .copyWith(fontWeight: FontWeight.bold),
            ),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: dark ? RColors.darkContainer : RColors.borderPrimary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Iconsax.arrow_right_3,
                color: RColors.primary,
                size: iconSize,
              ),
            )
          ],
        ),
      ),
    );
  }
}
