import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:resqtraining/core/constants/sizes.dart';
import '../controllers/edit_personal_info_controller.dart';
import '../models/user_profile_model.dart';

class EditPersonalInfoScreen extends StatelessWidget {
  const EditPersonalInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final EditPersonalInfoController controller = Get.put(EditPersonalInfoController());

    return Scaffold(
      appBar: AppBar(title: const Text("Edit Personal Info")),
      body: Padding(
        padding: const EdgeInsets.all(RSizes.defaultSpace),
        child: SingleChildScrollView(
          child: Form(
            key: controller.formKey,
            child: Obx(() => Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Blood Type",
                      style: Theme.of(context).textTheme.titleMedium),
                ),
                const SizedBox(height: RSizes.spaceBtwItems),
                DropdownButtonFormField<String>(
                  value: controller.selectedBloodType.value.isNotEmpty
                      ? controller.selectedBloodType.value
                      : null,
                  decoration: const InputDecoration(
                    labelText: 'Select Blood Type',
                    border: OutlineInputBorder(),
                  ),
                  items: controller.bloodTypes.map((bt) {
                    return DropdownMenuItem(
                      value: bt,
                      child: Text(bt),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) controller.selectedBloodType.value = val;
                  },
                  validator: (value) =>
                  value == null || value.trim().isEmpty ? 'Blood type is required' : null,
                ),

                const SizedBox(height: 24),

                /// Chronic Diseases
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Chronic Diseases",
                        style: Theme.of(context).textTheme.titleMedium),
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: controller.addDisease,
                    ),
                  ],
                ),
                const SizedBox(height: RSizes.spaceBtwItems),
                ...List.generate(controller.chronicDiseases.length, (i) {
                  final disease = controller.chronicDiseases[i];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          TextFormField(
                            initialValue: disease.name,
                            decoration: const InputDecoration(labelText: 'Name'),
                            onChanged: (val) => controller.chronicDiseases[i] =
                                ChronicDisease(name: val, diagnosedYear: disease.diagnosedYear),
                            validator: (val) =>
                            val == null || val.isEmpty ? 'Name is required' : null,
                          ),
                          const SizedBox(height: RSizes.spaceBtwItems),
                          TextFormField(
                            initialValue: disease.diagnosedYear,
                            keyboardType: TextInputType.number,
                            decoration:
                            const InputDecoration(labelText: 'Diagnosed Year'),
                            onChanged: (val) => controller.chronicDiseases[i] =
                                ChronicDisease(name: disease.name, diagnosedYear: val),
                            validator: (val) =>
                            val == null || val.isEmpty ? 'Diagnosed year is required' : null,
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => controller.removeDisease(i),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),

                const SizedBox(height: 16),

                /// Chronic Medications
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Chronic Medications",
                        style: Theme.of(context).textTheme.titleMedium),
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: controller.addMedication,
                    ),
                  ],
                ),
                const SizedBox(height: RSizes.spaceBtwItems),
                ...List.generate(controller.chronicMedications.length, (i) {
                  final med = controller.chronicMedications[i];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          TextFormField(
                            initialValue: med.name,
                            decoration: const InputDecoration(labelText: 'Name'),
                            onChanged: (val) => controller.chronicMedications[i] =
                                ChronicMedication(name: val, dosage: med.dosage, frequency: med.frequency),
                            validator: (val) =>
                            val == null || val.isEmpty ? 'Name is required' : null,
                          ),
                          const SizedBox(height: RSizes.spaceBtwItems),
                          TextFormField(
                            initialValue: med.dosage,
                            decoration: const InputDecoration(labelText: 'Dosage'),
                            onChanged: (val) => controller.chronicMedications[i] =
                                ChronicMedication(name: med.name, dosage: val, frequency: med.frequency),
                            validator: (val) =>
                            val == null || val.isEmpty ? 'Dosage is required' : null,
                          ),
                          const SizedBox(height: RSizes.spaceBtwItems),
                          TextFormField(
                            initialValue: med.frequency,
                            decoration: const InputDecoration(labelText: 'Frequency'),
                            onChanged: (val) => controller.chronicMedications[i] =
                                ChronicMedication(name: med.name, dosage: med.dosage, frequency: val),
                            validator: (val) =>
                            val == null || val.isEmpty ? 'Frequency is required' : null,
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => controller.removeMedication(i),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: controller.saveChanges,
                    child: const Text("Save Changes"),
                  ),
                ),
              ],
            )),
          ),
        ),
      ),
    );
  }
}
