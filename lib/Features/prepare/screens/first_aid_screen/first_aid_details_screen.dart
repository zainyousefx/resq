import 'package:flutter/material.dart';
import 'package:resqtraining/core/constants/sizes.dart';
import '../../../../core/common/widgets/appbar/appbar.dart';
import '../../../../core/constants/colors.dart';
import '../../models/first_aid_model.dart';

class FirstAidDetailView extends StatelessWidget {
  final AidResponse item;

  const FirstAidDetailView({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final procedures = item.firstAidProcedures;

    return Scaffold(
      appBar: RAppBar(
        title: Text(item.topic),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection("Emergency Steps", procedures.emergencySteps),
            const SizedBox(height: RSizes.spaceBtwItems),
            _buildSection("Giving Care", procedures.givingCare),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, dynamic data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
                fontSize: RSizes.fontSizeXLg,
                fontWeight: FontWeight.bold,
                color: RColors.primary)),
        const SizedBox(height: RSizes.spaceBtwItems),
        const Divider(),
        const SizedBox(height: 10),
        _buildNestedContent(data),
      ],
    );
  }

  Widget _buildNestedContent(dynamic data, {String? subsection}) {
    if (data is List) {
      // Direct list of steps
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (subsection != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Text(_formatKey(subsection),
                  style: const TextStyle(
                      fontSize: RSizes.fontSizeLg,
                      fontWeight: FontWeight.w900)),
            ),
          ...data.map((e) => _buildStepCard(FirstAidStep.fromJson(e))),
        ],
      );
    } else if (data is Map<String, dynamic>) {
      // Nested map (subsections)
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: data.entries.map((entry) {
          return Padding(
            padding: const EdgeInsets.only(top: 6),
            child: _buildNestedContent(entry.value, subsection: entry.key),
          );
        }).toList(),
      );
    }

    return const SizedBox.shrink(); // Fallback
  }

  Widget _buildStepCard(FirstAidStep step) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        margin: const EdgeInsets.only(bottom: RSizes.md),
        elevation: 2,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(RSizes.borderRadiusLg)),
        child: Container(
          constraints: const BoxConstraints(minHeight: RSizes.minHeight),
          padding: const EdgeInsets.all(RSizes.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Step number (left)
              SizedBox(
                width: 70,
                child: Text(
                  "Step ${step.step}",
                  style: const TextStyle(
                      fontSize: RSizes.fontSizeMd,
                      fontWeight: FontWeight.bold,
                      color: RColors.primary),
                ),
              ),

              const SizedBox(width: RSizes.spaceBtwItems),

              // Description (right)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      step.description,
                      style: const TextStyle(
                        fontSize: RSizes.fontSizeMd,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (step.symptoms != null && step.symptoms!.isNotEmpty) ...[
                      const SizedBox(height: RSizes.spaceBtwText),
                      const Text("Symptoms:",
                          style: TextStyle(
                              fontSize: RSizes.fontSizeMd,
                              fontWeight: FontWeight.bold,
                              color: RColors.primary)),
                      ...step.symptoms!.map((s) => Text("• $s",
                          style: const TextStyle(
                              fontSize: RSizes.fontSizeMd,
                              fontWeight: FontWeight.bold))),
                    ],
                    if (step.substeps != null && step.substeps!.isNotEmpty) ...[
                      const SizedBox(height: RSizes.spaceBtwText),
                      const Text("SubSteps:",
                          style: TextStyle(
                              fontSize: RSizes.fontSizeMd,
                              fontWeight: FontWeight.bold,
                              color: RColors.primary)),
                      ...step.substeps!.map(
                        (s) => Text("• $s",
                            style: const TextStyle(
                                fontSize: RSizes.fontSizeMd,
                                fontWeight: FontWeight.bold)),
                      )
                    ],
                    if (step.note != null && step.note!.isNotEmpty) ...[
                      const SizedBox(height: RSizes.spaceBtwText),
                      Text("Note: ${step.note}",
                          style: const TextStyle(
                              fontStyle: FontStyle.italic,
                              fontSize: RSizes.fontSizeSm)),
                    ],
                    if (step.reference != null &&
                        step.reference!.isNotEmpty) ...[
                      const SizedBox(height: RSizes.spaceBtwText),
                      Text(
                        "${step.reference}",
                        style: const TextStyle(
                          fontSize: RSizes.fontSizeSm,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatKey(String key) {
    return key.replaceAll('_', ' ').replaceAll('-', ' ').splitMapJoin(
          RegExp(r'[A-Za-z0-9]+'),
          onMatch: (m) =>
              '${m[0]![0].toUpperCase()}${m[0]!.substring(1).toLowerCase()}',
          onNonMatch: (n) => n,
        );
  }
}
