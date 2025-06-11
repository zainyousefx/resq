class AidResponse {
  final String id;
  final String topic;
  final FirstAidProcedures firstAidProcedures;

  AidResponse({
    required this.id,
    required this.topic,
    required this.firstAidProcedures,
  });

  factory AidResponse.fromJson(Map<String, dynamic> json) {
    return AidResponse(
      id: json['id'],
      topic: json['topic'],
      firstAidProcedures: FirstAidProcedures.fromJson(json['first_aid_procedures']),
    );
  }
}

class FirstAidProcedures {
  final dynamic emergencySteps; // Can be a list or a map
  final dynamic givingCare;     // Can be a list or a map

  FirstAidProcedures({
    required this.emergencySteps,
    required this.givingCare,
  });

  factory FirstAidProcedures.fromJson(Map<String, dynamic> json) {
    return FirstAidProcedures(
      emergencySteps: json['emergency_steps'],
      givingCare: json['giving_care'],
    );
  }
}

class FirstAidStep {
  final int step;
  final String description;
  final List<String>? symptoms;
  final List<String>? substeps;
  final String? note;
  final String? reference;

  FirstAidStep({
    required this.step,
    required this.description,
    this.symptoms,
    this.substeps,
    this.note,
    this.reference,
  });

  factory FirstAidStep.fromJson(Map<String, dynamic> json) {
    return FirstAidStep(
      step: json['step'],
      description: json['description'],
      symptoms: (json['symptoms'] as List?)?.map((e) => e.toString()).toList(),
      substeps: (json['substeps'] as List?)?.map((e) => e.toString()).toList(),
      note: json['note'],
      reference: json['reference'],
    );
  }
}
