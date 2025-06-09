import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../constants/colors.dart';
import '../../../constants/images_strings.dart';
import '../custom_shapes/Containers/circular_container.dart';
class RUserProfileTile extends StatelessWidget {
  const RUserProfileTile({
    super.key, required this.onPressed,
  });
final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      /// make RCircularImage class later
      leading: const RCircularContainer(width: 50,height: 50,child: Image(image: AssetImage(RImages.user))),
      title: Text('Zain Mohammad', style: Theme.of(context).textTheme.headlineMedium!.apply(color: RColors.white)),
      subtitle: Text('zainmohammad@gmail.com', style: Theme.of(context).textTheme.bodyMedium!.apply(color: RColors.white)),
      trailing: IconButton(onPressed: onPressed, icon: const Icon(Iconsax.edit, color: RColors.white,)),
    );
  }
}