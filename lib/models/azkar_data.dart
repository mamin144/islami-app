class AzkarData {
  final String category;
  final int count;

  final String description;
  final String content;

  AzkarData({
    required this.category,
    required this.count,
    required this.description,
    required this.content,
  });

  factory AzkarData.fromJson(Map<String, dynamic> json) {
    return AzkarData(
      category: json['category'] ?? '',
      content: json['content'] ?? '',
      count: int.tryParse(json['count'].toString()) ?? 1, // يحول String لـ int
      description: json['description'] ?? '',
    );
  }
}
