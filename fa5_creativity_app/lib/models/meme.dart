class Meme {
  final String id;
  final String name;
  final String url;
  final int width;
  final int height;
  final int boxCount;

  const Meme({
    required this.id,
    required this.name,
    required this.url,
    required this.width,
    required this.height,
    required this.boxCount,
  });

  factory Meme.fromJson(Map<String, dynamic> json) {
    return Meme(
      id: json['id'].toString(),
      name: json['name'] ?? 'Meme',
      url: json['url'] ?? '',
      width: json['width'] ?? 0,
      height: json['height'] ?? 0,
      boxCount: json['box_count'] ?? 0,
    );
  }
}