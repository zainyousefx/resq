import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:resqtraining/Features/personalization/screens/widgets/outlined_button.dart';
import 'package:resqtraining/Features/prepare/screens/my_safety/trusted_contacts_screen.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/sizes.dart';

import '../../controllers/search_controller.dart';
import 'contact_card.dart';

class SearchUserScreen extends StatelessWidget {
  SearchUserScreen({super.key});

  final UserSearchController controller = Get.find();
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RSettingButton(
          onPressed: () async {
            await controller.fetchTrustedContacts();
            Get.to(() => TrustedContactsScreen());
          },
          icon: Icons.supervised_user_circle,
          title: 'Trusted Network',
          subtitle: "Your support network and contacts",
          color: Colors.green,
        ),
        SizedBox(
          height: RSizes.spaceBtwSections,
        ),
        SizedBox(
          width: double.infinity,
          child: Obx(() {
            return ElevatedButton(
              onPressed: controller.isLoadingButton.value
                  ? () {} // do nothing when already loading
                  : controller.markSafe,
              child: controller.isLoadingButton.value
                  ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
                  : const Text("Mark Yourself Safe"),
            );
          }),
        ),
        SizedBox(
          height: RSizes.spaceBtwSections,
        ),
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey.withAlpha((0.1 * 255).round()),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.shield_moon,
                  size: RSizes.iconMd, color: RColors.primary),
            ),
            SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Trusted Network',
                    style: Theme.of(context).textTheme.headlineSmall!,
                  ),
                  const Text('Find and add emergency contacts'),
                ],
              ),
            )
          ],
        ),
        const SizedBox(height: RSizes.spaceBtwItems),
        // Search field
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: TextField(
            controller: searchController,
            decoration: InputDecoration(
              labelText: 'Search by name or username',
              suffixIcon: IconButton(
                icon: const Icon(Icons.search),
                onPressed: () {
                  controller.searchUsers(searchController.text);
                },
              ),
              border: const OutlineInputBorder(),
            ),
            onSubmitted: controller.searchUsers,
          ),
        ),

        // Results or loading
        Obx(() {
          if (controller.isLoading.value) {
            return const CircularProgressIndicator(color: RColors.primary,);
          } else if (controller.searchResults.isEmpty) {
            return const Text('No users found.');
          } else {
            return SizedBox(
              height: 300,
              child: ListView.builder(
                itemCount: controller.searchResults.length,
                itemBuilder: (context, index) {
                  final user = controller.searchResults[index];
                  return TrustedUserCard(
                      userId: user.id,
                      userName: user.username,
                      fullName: '${user.firstName} ${user.lastName}',
                      role: user.role,
                      lastSeen : user.lastSeen,
                      location:user.location,
                      online: user.online,
                      photoUrl: user.photoUrl,
                      isLoading: controller.loadingUserIds.contains(user.id),
                      onTrailingPressed: () async {
                        await controller.addToTrustedContacts(user.id);
                      });
                },
              ),
            );
          }
        }),
      ],
    );
  }
}
