import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resqtraining/core/common/widgets/appbar/appbar.dart';

import 'package:resqtraining/core/common/widgets/custom_shapes/Containers/primary_header_container.dart';
import 'package:resqtraining/core/common/widgets/list_tiles/settings_menu_tile.dart';
import 'package:resqtraining/core/common/widgets/texts/section_heading.dart';
import 'package:resqtraining/core/constants/colors.dart';

import '../../../../core/common/widgets/list_tiles/user_profile_tile.dart';
import '../../../../core/constants/sizes.dart';
import '../profile/profile.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Header
            RPrimaryHeaderContainer(
                child: Column(
              children: [
                ///-- AppBar
                RAppBar(
                    title: Text('Account',
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium!
                            .apply(color: RColors.white))),
                //const SizedBox(height: RSizes.spaceBtwSections),
                ///--user profile card
                 RUserProfileTile(onPressed:() => Get.to(()=> const ProfileScreen())),
                const SizedBox(height: RSizes.spaceBtwSections),
              ],
            )),

            /// body
            Padding(
              padding: const EdgeInsets.all(RSizes.defaultSpace),
              child: Column(
                children: [
                  /// Account settings
                  const RSectionHeading(title:'Account Settings', showActionButton: false),
                  const SizedBox(height: RSizes.spaceBtwSections),
                  const RSettingsMenuTile(
                      icon: Iconsax.safe_home,
                      title: 'My Addresses',
                      subTitle: 'Set your addresses'),
                  const RSettingsMenuTile(
                      icon: Iconsax.message_question,
                      title: 'FAQ',
                      subTitle: 'Find answers to common questions'),
                  const RSettingsMenuTile(
                      icon: Iconsax.people,
                      title: 'Emergency Contacts',
                      subTitle:
                          'Add trusted contacts to notify during disasters'),
                  const RSettingsMenuTile(
                      icon: Iconsax.buildings,
                      title: 'Partner Organizations',
                      subTitle: 'Syrian Arab Red Crescent, Lattakia Fire Dept'),
                  const RSettingsMenuTile(
                      icon: Iconsax.notification,
                      title: 'Notifications',
                      subTitle: 'Set your notifications'),
                  const RSettingsMenuTile(
                      icon: Iconsax.security_card,
                      title: 'Account Privacy',
                      subTitle: 'Manage data usage and connected accounts'),

                  /// App settings
                  const SizedBox(height: RSizes.spaceBtwSections),
                  const RSectionHeading(title:'App Settings', showActionButton: false),
                  const SizedBox(height: RSizes.spaceBtwSections),
                  const RSettingsMenuTile(
                      icon: Iconsax.document_upload,
                      title: 'Load data',
                      subTitle: 'upload data to your cloud'),
                  RSettingsMenuTile(
                    icon: Iconsax.location,
                    title: 'GeoLocation',
                    subTitle: 'Set recommendation based on your location',
                    trailing: Switch(value: true, onChanged: (value) {}),
                  ),
                  RSettingsMenuTile(
                    icon: Iconsax.image,
                    title: 'HD Image Quality',
                    subTitle: 'Set Image Quality to be seen',
                    trailing: Switch(value: false, onChanged: (value) {}),
                  ),

                  /// LogOut Button
                  const SizedBox(height: RSizes.spaceBtwSections),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                        onPressed: () {}, child: const Text('Logout')),
                  ),
                  const SizedBox(height: RSizes.spaceBtwSections * 2),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
