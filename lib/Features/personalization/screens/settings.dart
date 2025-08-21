import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resqtraining/Features/personalization/screens/edit_user_info_screen.dart';
import 'package:resqtraining/Features/personalization/screens/widgets/outlined_button.dart';

import '../../../../core/common/widgets/appbar/appbar.dart';
import '../../../../core/common/widgets/custom_shapes/Containers/primary_header_container.dart';
import '../../../../core/common/widgets/list_tiles/expandable_tile.dart';
import '../../../../core/common/widgets/list_tiles/user_profile_tile.dart';
import '../../../../core/common/widgets/list_tiles/settings_menu_tile.dart';
import '../../../../core/common/widgets/texts/section_heading.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/sizes.dart';
import '../../../data/services/geolocater.dart';
import '../controllers/settings_controller.dart';
import 'audit_screen.dart';
import 'change_password/change_password_screen.dart';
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
                          ? () {} // disable tap during upload
                          : () async {
                              await controller.updateProfilePicture();
                            },onDeleteTap: controller.isUploadingPicture.value
                        ? () {}
                        : () async {
                      await controller.deleteProfilePicture();
                    },
                      name:
                          "${profile.user.firstName} ${profile.user.lastName}",
                      email: profile.user.email,
                      imageUrl: profile.profilePicture,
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
                    RSectionHeading(
                        title: 'USER INFO',
                        onPressed: () {
                          Get.to(() => EditUserInfoScreen());
                        }),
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

                    const SizedBox(height: RSizes.spaceBtwSections),

                    RSectionHeading(
                        title: 'PERSONAL INFO',
                        onPressed: () {
                          Get.to(() => EditPersonalInfoScreen());
                        }),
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
                    const SizedBox(height: RSizes.spaceBtwSections),
                    RSettingButton(
                      icon: Iconsax.location,
                      title: 'Location Tracking',
                      subtitle: controller.isTrackingLocation.value
                          ? 'Tracking is ON'
                          : 'Tracking is OFF',
                      color: Theme.of(context).brightness == Brightness.dark
                          ? RColors.white
                          : RColors.black,
                      trailing: Obx(() => Switch(
                        value: controller.isTrackingLocation.value,
                        onChanged: (value) async {
                          controller.isTrackingLocation.value = value;

                          if (value) {
                            // Start tracking
                            await GeolocatorService.startTracking(
                              context: context,
                              onData: (position) async {
                                controller.lastKnownPosition.value = position;
                                // Send location to server
                                await controller.sendLocationToServer(
                                  position.latitude,
                                  position.longitude,
                                );
                              },
                            );
                          } else {
                            // Stop tracking
                            GeolocatorService.stopTracking();
                          }
                        },
                      )),
                      onPressed: () {
                        // Optional: toggle when button itself is tapped
                        controller.isTrackingLocation.value =
                        !controller.isTrackingLocation.value;
                      },
                    ),

                    const SizedBox(height: RSizes.spaceBtwItems),



                    RSettingButton(
                      onPressed: () async {
                        final SettingsController controller = Get.find();
                        await controller.logout();
                      },
                      icon: Iconsax.logout_1,
                      title: 'Logout',
                      subtitle: 'Sign out of your account',
                      color: Theme.of(context).brightness == Brightness.dark
                          ? RColors.white
                          : RColors.black,
                    ),
                    const SizedBox(height: RSizes.spaceBtwItems),
                    RSettingButton(
                      onPressed:() => Get.to(() => const ChangePasswordScreen()),
                      icon: Icons.key,
                      title: 'Change Password',
                      subtitle: 'update your security credentials',
                      color: Theme.of(context).brightness == Brightness.dark
                          ? RColors.white
                          : RColors.black,
                    ),


                    const SizedBox(height: RSizes.spaceBtwItems),
                    RSettingButton(
                      onPressed: () {
                        Get.defaultDialog(
                          radius: 10,
                          barrierDismissible: false,
                          title: "Are you sure?",
                          titleStyle: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold),
                          middleText: "This will deactivate your account temporarily.",
                          middleTextStyle: const TextStyle(color: Colors.white),
                          backgroundColor: Colors.black,
                          textConfirm: "Yes",
                          textCancel: "Cancel",
                          confirmTextColor: Colors.white,
                          cancelTextColor: Colors.orange,
                          buttonColor: Colors.orange, // This colors the confirm button
                          onConfirm: () {
                            Get.back();
                            Get.find<SettingsController>().deactivateAccount();
                          },
                        );

                      },
                      icon: Icons.person_off,
                      title: 'Deactivate Account',
                      subtitle: 'Temporarily disable your account',
                      color: Colors.orange,
                    ),
                    const SizedBox(height: RSizes.spaceBtwItems),
                  RSettingButton(
                    onPressed: () {
                      Get.defaultDialog(
                        radius: 10,
                        barrierDismissible: false,
                        title: "Are you sure?",
                        titleStyle: const TextStyle(color: RColors.primary, fontWeight: FontWeight.bold),
                        middleText: "This will permanently delete your account. This action cannot be undone.",
                        backgroundColor: Colors.black,
                        textConfirm: "Delete",
                        textCancel: "Cancel",
                        confirmTextColor: Colors.black,
                        cancelTextColor: RColors.primary,
                        buttonColor: RColors.primary,
                        onConfirm: () {
                          Get.back();
                          Get.find<SettingsController>().deleteAccount();
                        },
                      );
                    },
                    icon: Icons.delete_forever,
                    title: 'Delete Account',
                    subtitle: 'Permanently remove your account',
                    color: RColors.primary,
                  ),
                    const SizedBox(height: RSizes.spaceBtwItems),
                    RSettingButton(
                      onPressed: () => Get.to(() => const AuditScreen()),
                      icon: Iconsax.document_text,
                      title: 'My Audits',
                      subtitle: 'View your account activity',
                      color: Colors.blue,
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
