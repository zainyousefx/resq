import 'package:flutter/material.dart';
import 'package:resqtraining/core/utils/helpers/helper_functions.dart';

import '../../../../constants/colors.dart';
import '../../../../constants/sizes.dart';

class RCircularImage extends StatelessWidget {
  const RCircularImage(
      {super.key,
      this.fit = BoxFit.cover,
      required this.image,
      this.isNetworkImage = false,
      this.overlayColor,
      this.backgroundColor,
      this.width = 56,
      this.height = 56,
      this.padding = RSizes.sm});

  final BoxFit? fit;
  final String image;
  final bool isNetworkImage;
  final Color? overlayColor;
  final Color? backgroundColor;
  final double width, height, padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        ///of image background is null switch it to light and dark mode color design
        color: backgroundColor ?? (RHelperFunctions.isDarkMode(context) ? RColors.black : RColors.white),
        borderRadius: BorderRadius.circular(100)
      ),
      child: Center(
        child: Image(fit:fit, image: isNetworkImage? NetworkImage(image):AssetImage(image) as ImageProvider ),
      ),
    );
  }
}
