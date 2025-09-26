class SourcesListData {
  late final String status;
  late final List<SourceData> sources;

  SourcesListData({required this.status, required this.sources});

  factory SourcesListData.fromJson(Map<String, dynamic> json) {
    var sourcesJson = json['sources'] as List;
    List<SourceData> sourcesList =
    sourcesJson.map((e) => SourceData.fromJson(e)).toList();

    return SourcesListData(
      status: json['status'] ?? '',
      sources: sourcesList,
    );
  }
}

class SourceData {
  final String id;
  final String name;
  final String description;
  final String url;
  final String category;
  final String language;
  final String country;

  SourceData({
    required this.id,
    required this.name,
    required this.description,
    required this.url,
    required this.category,
    required this.language,
    required this.country,
  });

  factory SourceData.fromJson(Map<String, dynamic> json) {
    return SourceData(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      url: json['url'] ?? '',
      category: json['category'] ?? '',
      language: json['language'] ?? '',
      country: json['country'] ?? '',
    );
  }
}
