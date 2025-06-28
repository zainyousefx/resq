import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../constants/colors.dart';

class ExpandableTile extends StatelessWidget {
  const ExpandableTile({
    super.key,
    required this.icon,
    required this.title,
    required this.controller,
    required this.items,
    required this.formatItem,
  });

  final IconData icon;
  final String title;
  final RxBool controller;
  final List items;
  final String Function(dynamic item) formatItem;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: controller.toggle,
          child: ListTile(
            leading: Icon(icon,size: 28, color: RColors.primary),
            title: Text(title,style: Theme.of(context).textTheme.titleMedium),
            subtitle: items.isEmpty
                ? const Text('None')
                : Obx(() => Text(controller.value ? '' : 'Tap to expand')),
            trailing: Obx(() => Icon(
                controller.value ? Iconsax.arrow_up : Iconsax.arrow_down)),
          ),
        ),
        Obx(() {
          if (!controller.value || items.isEmpty) return const SizedBox.shrink();
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: items
                  .map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 6.0),
                child: Text('- ${formatItem(item)}',
                    style: Theme.of(context).textTheme.bodyMedium),
              ))
                  .toList(),
            ),
          );
        }),
      ],
    );
  }
}
