import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../viewmodels/news_provider.dart';
import '../widgets/empty_widget.dart';
import '../widgets/news_card.dart';
import 'detail_screen.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Yêu thích'),
      ),
      body: Consumer<NewsProvider>(
        builder: (context, provider, child) {
          if (provider.favoriteNews.isEmpty) {
            return const EmptyWidget(
              message: 'Chưa có bài viết nào trong danh sách yêu thích',
            );
          }

          return ListView.builder(
            itemCount: provider.favoriteNews.length,
            itemBuilder: (context, index) {
              final news = provider.favoriteNews[index];

              return NewsCard(
                news: news,
                isFavorite: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailScreen(news: news),
                    ),
                  );
                },
                onFavoriteTap: () {
                  provider.toggleFavorite(news);

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Đã xóa khỏi danh sách yêu thích'),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}