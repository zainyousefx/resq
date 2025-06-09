import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resqtraining/Features/personalization/screens/profile/widgets/profile_menu.dart';
import 'package:resqtraining/core/common/widgets/appbar/appbar.dart';
import 'package:resqtraining/core/common/widgets/custom_shapes/Containers/circular_image.dart';

import '../../../../core/common/widgets/texts/section_heading.dart';
import '../../../../core/constants/images_strings.dart';
import '../../../../core/constants/sizes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const RAppBar(
        showBackArrow: true,
        title: Text('Profile'),
      ),

      ///body
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(RSizes.defaultSpace),
          child: Column(
            children: [
              ///profile Picture
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    const RCircularImage(
                        image: RImages.user, width: 90, height: 90),
                    TextButton(
                        onPressed: () {},
                        child: const Text('Change Profile Picture')),
                  ],
                ),
              ),

              ///Details
              const SizedBox(height: RSizes.spaceBtwItems / 2),
              const Divider(),
              const SizedBox(height: RSizes.spaceBtwItems),

              /// Heading Profile Info

              const RSectionHeading(
                  title: 'profile details', showActionButton: false),
              const SizedBox(height: RSizes.spaceBtwItems),

              RProfileMenu(
                  title: 'Name', value: 'Zain Mohammad', onPressed: () {}),
              RProfileMenu(
                  title: 'UserName', value: 'zainyousefx', onPressed: () {}),

              const SizedBox(height: RSizes.spaceBtwItems),
              const Divider(),
              const SizedBox(height: RSizes.spaceBtwItems),

              ///Heading personal info
              const RSectionHeading(
                  title: 'Personal information', showActionButton: false),
              const SizedBox(height: RSizes.spaceBtwItems),

              RProfileMenu(
                  title: 'E-mail',
                  value: 'zainMohammad@gmail.com',
                  onPressed: () {}),
              RProfileMenu(
                  title: 'phone Number', value: '0994365875', onPressed: () {}),
              RProfileMenu(title: 'Blood Type', value: 'B-', onPressed: () {}),
              RProfileMenu(
                  title: 'Chronic Meds', value: '   - - - -', onPressed: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
