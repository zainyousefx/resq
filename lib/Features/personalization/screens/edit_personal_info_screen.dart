import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:resqtraining/Features/personalization/screens/settings.dart';
import 'package:resqtraining/core/constants/sizes.dart';
import '../controllers/settings_controller.dart';
import '../models/user_profile_model.dart';
import '../../../../core/utils/popups/loaders.dart';

class EditPersonalInfoScreen extends StatefulWidget {
  const EditPersonalInfoScreen({super.key});

  @override
  State<EditPersonalInfoScreen> createState() => _EditPersonalInfoScreenState();
}

class _EditPersonalInfoScreenState extends State<EditPersonalInfoScreen> {
  final _controller = Get.find<SettingsController>();
  final _formKey = GlobalKey<FormState>();

  String? selectedBloodType;
  List<ChronicDisease> diseases = [];
  List<ChronicMedication> medications = [];

  static const List<String> bloodTypes = [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-',
  ];

  @override
  void initState() {
    super.initState();
    final profile = _controller.userProfile.value!;
    selectedBloodType = bloodTypes.contains(profile.bloodType) ? profile.bloodType : null;
    diseases = List.from(profile.chronicDiseases);
    medications = List.from(profile.chronicMedications);
  }

  void addDisease() {
    setState(() {
      diseases.add(ChronicDisease(name: '', diagnosedYear: ''));
    });
  }

  void removeDisease(int index) {
    setState(() {
      diseases.removeAt(index);
    });
  }

  void addMedication() {
    setState(() {
      medications.add(ChronicMedication(name: '', dosage: '', frequency: ''));
    });
  }

  void removeMedication(int index) {
    setState(() {
      medications.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Personal Info")),
      body: Padding(
        padding: const EdgeInsets.all(RSizes.defaultSpace),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Blood Type Dropdown
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Blood Type", style: Theme.of(context).textTheme.titleMedium),
                ),
                const SizedBox(height: RSizes.spaceBtwItems),
                DropdownButtonFormField<String>(
                  value: selectedBloodType,
                  decoration: const InputDecoration(
                    labelText: 'Select Blood Type',
                    border: OutlineInputBorder(),
                  ),
                  items: bloodTypes.map((bt) {
                    return DropdownMenuItem(
                      value: bt,
                      child: Text(bt),
                    );
                  }).toList(),
                  onChanged: (val) {
                    setState(() {
                      selectedBloodType = val;
                    });
                  },
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Blood type is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),

                /// Chronic Diseases Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Chronic Diseases", style: Theme.of(context).textTheme.titleMedium),
                    IconButton(icon: const Icon(Icons.add), onPressed: addDisease),
                  ],
                ),
                const SizedBox(height: RSizes.spaceBtwItems),
                for (int i = 0; i < diseases.length; i++)
                  Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          TextFormField(
                            decoration: const InputDecoration(labelText: 'Name'),
                            initialValue: diseases[i].name,
                            onChanged: (val) => diseases[i] = ChronicDisease(
                              name: val,
                              diagnosedYear: diseases[i].diagnosedYear,
                            ),
                            validator: (val) {
                              if (val == null || val.trim().isEmpty) {
                                return 'Name is required';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: RSizes.spaceBtwItems),
                          TextFormField(
                            decoration: const InputDecoration(labelText: 'Diagnosed Year'),
                            initialValue: diseases[i].diagnosedYear,
                            keyboardType: TextInputType.number,
                            onChanged: (val) => diseases[i] = ChronicDisease(
                              name: diseases[i].name,
                              diagnosedYear: val,
                            ),
                            validator: (val) {
                              if (val == null || val.trim().isEmpty) {
                                return 'Diagnosed year is required';
                              }
                              return null;
                            },
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => removeDisease(i),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                /// Chronic Medications Section
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Chronic Medications", style: Theme.of(context).textTheme.titleMedium),
                    IconButton(icon: const Icon(Icons.add), onPressed: addMedication),
                  ],
                ),
                const SizedBox(height: RSizes.spaceBtwItems),
                for (int i = 0; i < medications.length; i++)
                  Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          TextFormField(
                            decoration: const InputDecoration(labelText: 'Name'),
                            initialValue: medications[i].name,
                            onChanged: (val) => medications[i] = ChronicMedication(
                              name: val,
                              dosage: medications[i].dosage,
                              frequency: medications[i].frequency,
                            ),
                            validator: (val) {
                              if (val == null || val.trim().isEmpty) {
                                return 'Name is required';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: RSizes.spaceBtwItems),
                          TextFormField(
                            decoration: const InputDecoration(labelText: 'Dosage'),
                            initialValue: medications[i].dosage,
                            onChanged: (val) => medications[i] = ChronicMedication(
                              name: medications[i].name,
                              dosage: val,
                              frequency: medications[i].frequency,
                            ),
                            validator: (val) {
                              if (val == null || val.trim().isEmpty) {
                                return 'Dosage is required';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: RSizes.spaceBtwItems),
                          TextFormField(
                            decoration: const InputDecoration(labelText: 'Frequency'),
                            initialValue: medications[i].frequency,
                            onChanged: (val) => medications[i] = ChronicMedication(
                              name: medications[i].name,
                              dosage: medications[i].dosage,
                              frequency: val,
                            ),
                            validator: (val) {
                              if (val == null || val.trim().isEmpty) {
                                return 'Frequency is required';
                              }
                              return null;
                            },
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => removeMedication(i),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                const SizedBox(height: 24),

                /// Save button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        Get.dialog(
                          const Center(child: CircularProgressIndicator()),
                          barrierDismissible: false,
                        );

                        await _controller.updatePersonalInfo(
                          bloodType: selectedBloodType!,
                          chronicDiseases: diseases,
                          chronicMedications: medications,
                        );

                        if (mounted) {
                          Get.back(); // close loader
                          RLoaders.successSnackBar(title: "Success", message: "Personal info updated");
                          Get.off(SettingsScreen());
                        }
                      }
                    },
                    child: const Text("Save Changes"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
