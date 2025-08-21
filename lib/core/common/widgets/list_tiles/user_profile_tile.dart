import 'package:flutter/material.dart';
import '../../../constants/colors.dart';
import '../custom_shapes/Containers/circular_container.dart';

class RUserProfileTile extends StatelessWidget {
  const RUserProfileTile({
    super.key,
    required this.onImageTap,
    required this.name,
    required this.email,
    required this.imageUrl,
    required this.onDeleteTap,
    this.isLoading = false,
  });

  final VoidCallback onImageTap;
  final VoidCallback onDeleteTap;
  final String name;
  final String email;
  final String imageUrl;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return ListTile(
        leading: Stack(
          children: [
            GestureDetector(
              onTap: onImageTap,
              child: RCircularContainer(
                width: 55,
                height: 55,
                child: ClipOval(
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    width: 55,
                    height: 55,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: GestureDetector(
                onTap: onImageTap,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black54,
                  ),
                  padding: const EdgeInsets.all(4),
                  child: const Icon(
                    Icons.camera_alt,
                    size: 14,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 0,
              right: 0,
              child: GestureDetector(
                onTap: onDeleteTap,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.redAccent.withOpacity(0.8),
                  ),
                  padding: const EdgeInsets.all(4),
                  child: const Icon(
                    Icons.delete_forever,
                    size: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            if (isLoading) // <-- only show after picking + during upload
              Positioned.fill(
                child: Container(
                  color: Colors.black38,
                  child: const Center(
                    child: SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      title: Text(
        name,
        style: Theme.of(context)
            .textTheme
            .headlineMedium!
            .apply(color: RColors.white),
      ),
      subtitle: Text(
        email,
        style: Theme.of(context)
            .textTheme
            .bodyMedium!
            .apply(color: RColors.white),
      ),
    );
  }
}
