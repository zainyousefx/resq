import 'package:flutter/material.dart';
import 'package:resqtraining/core/common/widgets/appbar/appbar.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/constants/sizes.dart';
class RHomeAppbar extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onIconPressed;
  final IconData icon;

  const RHomeAppbar({
    super.key,
    required this.title,
    required this.subtitle,
    this.onIconPressed,
    required this.icon ,
  });

  @override
  Widget build(BuildContext context) {
    return RAppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.labelMedium!.apply(color: RColors.grey)),
          Text(subtitle, style: Theme.of(context).textTheme.headlineMedium!.apply(color: RColors.grey)),
        ],
      ),
      actions: [
        if (onIconPressed != null)
          IconButton(
            onPressed: onIconPressed,
            icon: Icon(icon, color: RColors.white, size: RSizes.iconXL),
          )
        else
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Icon(icon, color: RColors.white, size: RSizes.iconXL),
          ),
      ],
    );
  }
}

