import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/colors.dart';
import '../../controllers/map_controller.dart';

class MapTabBar extends StatelessWidget {
  final MapControllerr controller;

  const MapTabBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final tabTypes = {
      'Hospitals': 'hospital',
      'Shelters': 'school',
      'Police': 'police',
    };

    return Obx(() => Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: tabTypes.entries.map((entry) {
          final isSelected = controller.selectedType.value == entry.value;
          return Expanded(
            child: GestureDetector(
              onTap: controller.isLoading.value
                  ? null
                  : () => controller.fetchMarkersByType(entry.value),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: isSelected ? RColors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    entry.key,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    ));
  }
}
