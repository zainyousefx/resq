import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';
import '../../controllers/search_controller.dart';
import 'package:get/get.dart';

class TrustedUserCard extends StatelessWidget {
  final int userId;
  final String fullName;
  final String userName;
  final String role;
  final String email;
  final String phone;
  final IconData? trailingIcon;
  final Color? trailingIconColor;
  final VoidCallback? onTrailingPressed;
  final bool? isMarkedSafe;
  final String? photoUrl;
  final bool isLoading;

  const TrustedUserCard(
      {super.key,
      required this.userId,
      required this.fullName,
      required this.userName,
      required this.role,
      this.trailingIcon,
      this.trailingIconColor,
      this.onTrailingPressed,
      this.isMarkedSafe,
      this.photoUrl,
      required this.email,
      required this.phone,
      this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile Icon
                if (photoUrl != null && photoUrl!.isNotEmpty)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.network(
                      photoUrl!,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          Icon(Icons.person, size: 30, color: Colors.white70),
                    ),
                  )
                else
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey[800],
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Icon(Icons.person,
                        size: 30, color: Colors.white70),
                  ),
                const SizedBox(width: 12),

                // Info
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
                        child: Text('$role Contact',
                            style: TextStyle(
                                color: RColors.primary, fontSize: 12)),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                // Action Button (add/delete)
                Obx(() {
                  final isUserLoading =
                  Get.find<UserSearchController>().loadingUserIds.contains(userId);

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
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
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
            // Email and phone
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                    width: 25,
                    height: 25,
                    decoration: BoxDecoration(
                      color: Colors.grey[800],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.email,
                        color: Colors.white70, size: 16)),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    email,
                    style: Theme.of(context).textTheme.bodyLarge!,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Container(
                    width: 25,
                    height: 25,
                    decoration: BoxDecoration(
                      color: Colors.grey[800],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.phone,
                        color: Colors.white70, size: 16)),
                const SizedBox(width: 12),
                Text(phone, style: Theme.of(context).textTheme.bodyLarge!),
              ],
            ),
            if (isMarkedSafe != null)
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    margin: const EdgeInsets.only(top: 4),
                    decoration: BoxDecoration(
                      color: isMarkedSafe!
                          ? Colors.green.withAlpha((0.1 * 255).round())
                          : RColors.primary.withAlpha((0.1 * 255).round()),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isMarkedSafe! ? Colors.green : RColors.primary,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isMarkedSafe!
                              ? Icons.shield
                              : Icons.warning_amber_rounded,
                          color: isMarkedSafe! ? Colors.green : RColors.primary,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          isMarkedSafe! ? 'Safe' : 'Not Safe',
                          style: TextStyle(
                            color:
                                isMarkedSafe! ? Colors.green : RColors.primary,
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
