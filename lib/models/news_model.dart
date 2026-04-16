import 'dart:typed_data';

class NewsModel {
  final int id;
  final String title;
  final String description;
  final String content;
  final String imageUrl;
  final String publishedAt;
  final bool isLocal;
  final Uint8List? imageBytes;

  NewsModel({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.imageUrl,
    required this.publishedAt,
    this.isLocal = false,
    this.imageBytes,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    final int id = json['id'] ?? 0;
    final String body = (json['body'] ?? '').toString();

    return NewsModel(
      id: id,
      title: (json['title'] ?? 'No title').toString(),
      description: body.length > 80 ? '${body.substring(0, 80)}...' : body,
      content: body,
      imageUrl: 'https://picsum.photos/seed/news$id/600/300',
      publishedAt: _fakeDateFromId(id),
      isLocal: false,
      imageBytes: null,
    );
  }

  static String _fakeDateFromId(int id) {
    final day = (id % 28) + 1;
    return '${day.toString().padLeft(2, '0')}/04/2026';
  }
}