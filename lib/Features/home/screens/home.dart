import 'dart:core';

import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resqtraining/Features/home/screens/widgets/home_appbar.dart';
import 'package:resqtraining/core/constants/sizes.dart';

import '../../../core/common/widgets/custom_shapes/Containers/primary_header_container.dart';
import '../../../core/common/widgets/custom_shapes/Containers/search_container.dart';
import '../../../core/constants/text_strings.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            RPrimaryHeaderContainer(
              child: Column(
                children: [
                  ///--AppBAr
                  RHomeAppbar(title:RTexts.homeAppbarTitle, subtitle: RTexts.homeAppbarSubTitle, icon: Iconsax.global),
                  SizedBox(height: RSizes.spaceBtwSections),

                  ///-- searchbar
                  RSearchContainer(text: 'Search your Locations'),
                  SizedBox(height: RSizes.spaceBtwSections),
                  SizedBox(height: RSizes.spaceBtwSections),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
