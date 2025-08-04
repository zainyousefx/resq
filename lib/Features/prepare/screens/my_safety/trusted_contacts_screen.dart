import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../core/constants/sizes.dart';
import '../../../../core/constants/colors.dart';
import '../../controllers/search_controller.dart';
import '../../models/MarkedUserModel.dart';
import 'contact_card.dart';

class TrustedContactsScreen extends StatelessWidget {
  TrustedContactsScreen({super.key});

  final controller = Get.find<UserSearchController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Trusted Contacts")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        } else if (controller.trustedContacts.isEmpty) {
          return const Center(child: Text("No trusted contacts found."));
        } else {
          return ListView.separated(
            padding: const EdgeInsets.all(RSizes.defaultSpace),
            itemCount: controller.trustedContacts.length,
            separatorBuilder: (_, __) =>
                const SizedBox(height: RSizes.spaceBtwItems),
            itemBuilder: (context, index) {
              final MarkedUserModel contact = controller.trustedContacts[index];
              final user = contact.user;

              return TrustedUserCard(
                userId: user.id,
                userName: user.username,
                fullName: '${user.firstName} ${user.lastName}',
                role: user.role,
                email: user.email,
                phone: user.phoneNumber,
                trailingIcon: Iconsax.profile_delete,
                trailingIconColor: RColors.primary,
                isMarkedSafe: contact.isMarkedSafe,
                photoUrl: contact.photoUrl,
                isLoading: controller.loadingUserIds.contains(user.id),
                onTrailingPressed: () async {
                  await controller.removeFromTrustedContacts(user.id);
                },
              );
            },
          );
        }
      }),
    );
  }
}
