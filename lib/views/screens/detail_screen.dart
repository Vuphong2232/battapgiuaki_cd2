import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/news_model.dart';
import '../../viewmodels/news_provider.dart';

class DetailScreen extends StatelessWidget {
  final NewsModel news;

  const DetailScreen({
    super.key,
    required this.news,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<NewsProvider>(
      builder: (context, provider, child) {
        final bool isFavorite = provider.isFavorite(news.id);

        return Scaffold(
          appBar: AppBar(
            title: const Text('Chi tiết tin tức'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                onPressed: () {
                  provider.toggleFavorite(news);
                  final nowFavorite = provider.isFavorite(news.id);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        nowFavorite
                            ? 'Đã thêm vào danh sách yêu thích'
                            : 'Đã xóa khỏi danh sách yêu thích',
                      ),
                    ),
                  );
                },
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.red : Colors.grey.shade700,
                ),
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                news.isLocal && news.imageBytes != null
                    ? Image.memory(
                  news.imageBytes!,
                  width: double.infinity,
                  height: 240,
                  fit: BoxFit.cover,
                )
                    : Image.network(
                  news.imageUrl,
                  width: double.infinity,
                  height: 240,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 240,
                      color: Colors.grey.shade300,
                      child: const Center(
                        child: Icon(Icons.broken_image, size: 56),
                      ),
                    );
                  },
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        news.title,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Icon(Icons.calendar_month, size: 18, color: Colors.grey),
                          const SizedBox(width: 6),
                          Text(
                            news.publishedAt,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Nội dung bài viết',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        news.content,
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.8,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            provider.toggleFavorite(news);
                            final nowFavorite = provider.isFavorite(news.id);

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  nowFavorite
                                      ? 'Đã thêm vào danh sách yêu thích'
                                      : 'Đã xóa khỏi danh sách yêu thích',
                                ),
                              ),
                            );
                          },
                          icon: Icon(
                            provider.isFavorite(news.id)
                                ? Icons.favorite
                                : Icons.favorite_border,
                          ),
                          label: Text(
                            provider.isFavorite(news.id)
                                ? 'Bỏ yêu thích'
                                : 'Yêu thích',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}