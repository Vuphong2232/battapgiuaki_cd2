import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/featured_news_section.dart';
import '../../viewmodels/news_provider.dart';
import '../widgets/custom_search_bar.dart';
import '../widgets/empty_widget.dart';
import '../widgets/error_message_widget.dart';
import '../widgets/loading_widget.dart';
import '../widgets/news_card.dart';
import 'add_news_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tin tức',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.menu),
            onSelected: (value) {
              if (value == 'add_news') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AddNewsScreen(),
                  ),
                );
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'add_news',
                child: Row(
                  children: [
                    Icon(Icons.add_box_outlined),
                    SizedBox(width: 8),
                    Text('Thêm mới tin tức'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Consumer<NewsProvider>(
        builder: (context, provider, child) {
          if (provider.errorMessage.isNotEmpty && !provider.isLoading) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(provider.errorMessage),
                ),
              );
            });
          }

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: CustomSearchBar(
                  onChanged: provider.searchNews,
                ),
              ),

              FeaturedNewsSection(
                newsList: provider.filteredNews,
                onNewsTap: (news) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailScreen(news: news),
                    ),
                  );
                },
              ),

              Expanded(
                child: _buildBody(context, provider),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, NewsProvider provider) {
    if (provider.isLoading) {
      return const LoadingWidget();
    }

    if (provider.errorMessage.isNotEmpty && provider.filteredNews.isEmpty) {
      return ErrorMessageWidget(
        message: provider.errorMessage,
        onRetry: provider.fetchNews,
      );
    }

    if (provider.filteredNews.isEmpty) {
      return const EmptyWidget(
        message: 'Không tìm thấy bài viết phù hợp',
      );
    }

    return RefreshIndicator(
      onRefresh: provider.refreshNews,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: provider.filteredNews.length,
        itemBuilder: (context, index) {
          final news = provider.filteredNews[index];

          return NewsCard(
            news: news,
            isFavorite: provider.isFavorite(news.id),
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
          );
        },
      ),
    );
  }
}