class Item {
  final int id;
  final String title;
  final String? summary;
  final String? imageUrl;
  final String? url;
  final String? publishedAt;

  Item({
    required this.id,
    required this.title,
    this.summary,
    this.imageUrl,
    this.url,
    this.publishedAt,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: json['id'] is int ? json['id'] : int.tryParse('${json['id']}') ?? 0,
      title: json['title'] ?? json['name'] ?? '',
      summary: json['summary'] ?? json['newsSite'] ?? json['description'] ?? '',
      imageUrl: json['imageUrl'] ?? json['image_url'] ?? json['image'] ?? null,
      url: json['url'] ?? json['link'] ?? null,
      publishedAt: json['publishedAt'] ?? json['published_at'] ?? null,
    );
  }
}
