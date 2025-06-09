class SafetyModule {
  final String id;
  final String phase;
  final String about;
  final String image;
  final String description;
  final List<Tip> tips;

  SafetyModule({
    required this.id,
    required this.phase,
    required this.about,
    required this.image,
    required this.description,
    required this.tips,
  });

  factory SafetyModule.fromJson(Map<String, dynamic> json) {
    return SafetyModule(
      id: json['id'],
      phase: json['phase'],
      about: json['about'],
      image: json['image'],
      description: json['description'],
      tips: (json['tips'] as List<dynamic>)
          .map((tipJson) => Tip.fromJson(tipJson))
          .toList(),
    );
  }
}

class Tip {
  final String image;
  final String title;
  final String? description;

  Tip({
    required this.image,
    required this.title,
    this.description,
  });

  factory Tip.fromJson(Map<String, dynamic> json) {
    return Tip(
      image: json['image'] ?? '',
      title: json['title'] ?? '',
      description: json['description'],
    );
  }
}
