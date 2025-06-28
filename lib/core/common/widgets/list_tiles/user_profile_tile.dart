import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../constants/colors.dart';
import '../custom_shapes/Containers/circular_container.dart';
class RUserProfileTile extends StatelessWidget {
  const RUserProfileTile({
    super.key,
    required this.onPressed,
    required this.name,
    required this.email,
    required this.imageUrl,
  });

  final VoidCallback onPressed;
  final String name;
  final String email;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: RCircularContainer(
        width: 50,
        height: 50,
        child: Image.network(
          imageUrl,
          fit: BoxFit.cover,
        ),
      ),
      title: Text(name,
          style: Theme.of(context)
              .textTheme
              .headlineMedium!
              .apply(color: RColors.white)),
      subtitle: Text(email,
          style: Theme.of(context)
              .textTheme
              .bodyMedium!
              .apply(color: RColors.white)),
    );
  }
}
