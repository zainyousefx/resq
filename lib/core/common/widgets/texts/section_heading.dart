import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../constants/colors.dart';

class RSectionHeading extends StatelessWidget {
  const RSectionHeading(
      {super.key,
      this.textColor,
      this.showActionButton = true,
      required this.title,
      this.onPressed});

  final Color? textColor;
  final bool showActionButton;
  final String title;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title,
            style: Theme.of(context)
                .textTheme
                .headlineSmall!
                .apply(color: textColor),
            maxLines: 1,
            overflow: TextOverflow.ellipsis),
        if (showActionButton)
          IconButton(
            onPressed: onPressed,
            icon: const Icon(Iconsax.edit, color: RColors.primary),
          ),
      ],
    );
  }
}
