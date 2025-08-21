import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../core/constants/colors.dart';
import '../../controllers/search_controller.dart';
import 'package:get/get.dart';

class TrustedUserCard extends StatelessWidget {
  final int userId;
  final String fullName;
  final String userName;
  final String role;
  final String lastSeen;
  final String location;
  final IconData? trailingIcon;
  final Color? trailingIconColor;
  final VoidCallback? onTrailingPressed;
  final String? photoUrl;
  final String? status;
  final bool isLoading;
  final bool online;

  const TrustedUserCard({
    super.key,
    required this.userId,
    required this.fullName,
    required this.userName,
    required this.role,
    required this.lastSeen,
    required this.location,
    required this.online,
    this.trailingIcon,
    this.trailingIconColor,
    this.onTrailingPressed,
    this.photoUrl,
    this.status,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    IconData statusIcon;
    String statusText;

    switch (status?.toLowerCase()) {
      case "safe":
        statusColor = Colors.green;
        statusIcon = Icons.shield;
        statusText = "Safe";
        break;
      case "rescued":
        statusColor = Colors.blueAccent;
        statusIcon = Icons.volunteer_activism;
        statusText = "Rescued";
        break;
      case "unsafe":
      default:
        statusColor = RColors.primary;
        statusIcon = Icons.warning_amber_rounded;
        statusText = "Not Safe";
    }

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //  Profile Icon with Online/Offline Dot
                Stack(
                  children: [
                    if (photoUrl != null && photoUrl!.isNotEmpty)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.network(
                          photoUrl!,
                          width: 55,
                          height: 55,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                          const Icon(Icons.person,
                              size: 30, color: Colors.white70),
                        ),
                      )
                    else
                      Container(
                        width: 55,
                        height: 55,
                        decoration: BoxDecoration(
                          color: Colors.grey[800],
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Icon(Icons.person,
                            size: 30, color: Colors.white70),
                      ),

                    //  Online/Offline Dot
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          color: online ? Colors.green : Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 12),

                // Info Section
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            fullName,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text('@$userName',
                          style: Theme.of(context).textTheme.labelLarge),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 4, horizontal: 10),
                        decoration: BoxDecoration(
                          color: RColors.primary.withAlpha((0.1 * 255).round()),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '$role Contact',
                          style: TextStyle(
                            color: RColors.primary,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                // Action Button (add/delete)
                Obx(() {
                  final isUserLoading = Get.find<UserSearchController>()
                      .loadingUserIds
                      .contains(userId);

                  return Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: trailingIconColor ?? Colors.green,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: isUserLoading
                        ? const Center(
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                          AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      ),
                    )
                        : IconButton(
                      icon: Icon(
                        trailingIcon ?? Icons.person_add_alt_1,
                        color: Colors.white,
                      ),
                      onPressed: onTrailingPressed,
                    ),
                  );
                }),
              ],
            ),
            // Location Row
            Container(
              padding: const EdgeInsets.all(10),
              //margin: const EdgeInsets.only(bottom: 1),
              decoration: BoxDecoration(
                color: Colors.grey.withAlpha((0.1 * 255).round()), // dark background
                borderRadius: BorderRadius.circular(12),),
              child: Row(
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: Colors.blueAccent.withAlpha((0.2 * 255).round()),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Iconsax.location,
                        color: Colors.blueAccent, size: 16),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Last Location',style: Theme.of(context).textTheme.labelLarge),
                        const SizedBox(height: 4),
                        Text(
                          location,
                          style: Theme.of(context).textTheme.bodyLarge!,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Last Seen Row
            Container(
                padding: const EdgeInsets.all(10),
                //margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.grey.withAlpha((0.1 * 255).round()), // dark background
                  borderRadius: BorderRadius.circular(12),),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: Colors.deepPurple.withAlpha((0.2 * 255).round()),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child:const  Icon(Iconsax.clock,
                        color: Colors.deepPurple, size: 16),
                  ),
                  const SizedBox(width: 12),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Last Seen',style: Theme.of(context).textTheme.labelLarge),
                        const SizedBox(height: 4),
                        Text(
                          lastSeen,
                          style: Theme.of(context).textTheme.bodyLarge!,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Status Row (Safe / Rescued / Not Safe)
            if (status != null)
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    margin: const EdgeInsets.only(top: 4),
                    decoration: BoxDecoration(
                      color: statusColor.withAlpha((0.1 * 255).round()),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: statusColor),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(statusIcon, color: statusColor, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          statusText,
                          style: TextStyle(
                            color: statusColor,
                            fontWeight: FontWeight.w500,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
