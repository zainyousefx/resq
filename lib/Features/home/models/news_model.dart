class NewsModel {
  final double lat;
  final double lon;
  final double depth;
  final double mag;
  final String place;
  final String title;
  final String time;

  NewsModel({
    required this.lat,
    required this.lon,
    required this.depth,
    required this.mag,
    required this.place,
    required this.title,
    required this.time,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      lat: (json['lat'] as num).toDouble(),
      lon: (json['lon'] as num).toDouble(),
      depth: (json['depth'] as num).toDouble(),
      mag: (json['mag'] as num).toDouble(),
      place: json['place'],
      title: json['title'],
      time: json['time'],
    );
  }
}
