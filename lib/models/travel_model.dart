class Travel {
  final String id;
  final String title;
  final String country;
  final String region;
  final String category;
  final String description;
  final String startDate;
  final String endDate;
  bool isFavorite;

  Travel({
    required this.id,
    required this.title,
    required this.country,
    required this.region,
    required this.category,
    required this.description,
    required this.startDate,
    required this.endDate, 
    required this.isFavorite,
  });

  factory Travel.fromJson(Map<String, dynamic> json) {
    return Travel(
      id : json['id'],
      title: json['title'],
      country: json['country'],
      region: json['region'],
      category: json['category'],
      description: json['description'],
      startDate: json['startDate'],
      endDate: json['endDate'],
      isFavorite: json['isFavorite'],
    );
  }
}