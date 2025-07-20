import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resqtraining/Features/personalization/screens/edit_user_info_screen.dart';

import '../../../../core/common/widgets/appbar/appbar.dart';
import '../../../../core/common/widgets/custom_shapes/Containers/primary_header_container.dart';
import '../../../../core/common/widgets/list_tiles/expandable_tile.dart';
import '../../../../core/common/widgets/list_tiles/user_profile_tile.dart';
import '../../../../core/common/widgets/list_tiles/settings_menu_tile.dart';
import '../../../../core/common/widgets/texts/section_heading.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/sizes.dart';
import '../controllers/settings_controller.dart';
import 'edit_personal_info_screen.dart';


class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsController controller = Get.find();

    return Scaffold(
      body: Obx(() {
        final profile = controller.userProfile.value;
        if (profile == null) {
          return const SizedBox.shrink();
        }

        return SingleChildScrollView(
          child: Column(
            children: [
              RPrimaryHeaderContainer(
                child: Column(
                  children: [
                    RAppBar(
                      title: Text(
                        'Account',
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium!
                            .apply(color: RColors.white),
                      ),
                    ),
        RUserProfileTile(
        onImageTap: controller.isUploadingPicture.value
        ? () {}  // disable tap during upload
            : () async {
        await controller.updateProfilePicture();
        },
        name: "${profile.user.firstName} ${profile.user.lastName}",
        email: profile.user.email,
        imageUrl: profile.profilePictures.isNotEmpty
        ? '$imagesAPI${profile.profilePictures.first}'
            : '$imagesAPI/media/profile/default_profile.jpg',
        isLoading: controller.isUploadingPicture.value,
        ),
                    const SizedBox(height: RSizes.spaceBtwSections),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(RSizes.defaultSpace),
                child: Column(
                  children: [
                     RSectionHeading(title: 'USER INFO', onPressed: () {
                      Get.to(() => EditUserInfoScreen());
                    } ),
                    const SizedBox(height: RSizes.spaceBtwItems),
                    RSettingsMenuTile(
                      icon: Iconsax.user,
                      title: 'Username',
                      subTitle: profile.user.username,
                    ),
                    RSettingsMenuTile(
                      icon: Iconsax.direct,
                      title: 'Email',
                      subTitle: profile.user.email,
                    ),
                    RSettingsMenuTile(
                      icon: Iconsax.call,
                      title: 'Phone Number',
                      subTitle: profile.user.phoneNumber,
                    ),
                    const Divider(),

                    const SizedBox(height: RSizes.spaceBtwSections),

                     RSectionHeading(title: 'PERSONAL INFO', onPressed: () {
                      Get.to(() => EditPersonalInfoScreen());
                    } ),
                    const SizedBox(height: RSizes.spaceBtwItems),

                    RSettingsMenuTile(
                      icon: Iconsax.drop,
                      title: 'Blood Type',
                      subTitle: profile.bloodType,
                    ),

                    // Expandable chronic diseases
                    ExpandableTile(
                      icon: Iconsax.hospital,
                      title: 'Chronic Diseases',
                      controller: controller.isDiseasesExpanded,
                      items: profile.chronicDiseases,
                      formatItem: (item) =>
                      '${item.name} (Diagnosed: ${item.diagnosedYear})',
                    ),

                    // Expandable chronic medications
                    ExpandableTile(
                      icon: Iconsax.medal,
                      title: 'Chronic Medications',
                      controller: controller.isMedsExpanded,
                      items: profile.chronicMedications,
                      formatItem: (item) =>
                      '${item.name} (${item.dosage}, ${item.frequency})',
                    ),
                    const Divider(),

                    const SizedBox(height: RSizes.spaceBtwSections),

                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () async {
                          final controller = Get.find<SettingsController>();
                          await controller.logout();
                        },
                        child: const Text('Logout'),
                      ),
                    ),
                    const SizedBox(height: RSizes.spaceBtwSections),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          // TODO: change password logic
                        },
                        child: const Text('Change Password'),
                      ),
                    ),
                    const SizedBox(height: RSizes.spaceBtwSections),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          // TODO: deactivate account logic
                        },
                        child: const Text('Deactivate Account'),
                      ),
                    ),
                    const SizedBox(height: RSizes.spaceBtwSections),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          // TODO: delete account logic
                        },
                        child: const Text('Delete Account'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
