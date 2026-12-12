import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news1/news/domain/entity/news_article_entity.dart';
import 'package:news1/news/ui/bloc/news_bloc.dart';
import 'package:news1/news/ui/bloc/news_event.dart';
import 'package:news1/news/ui/bloc/news_state.dart';
import 'package:news1/news/ui/page/news_detail_page.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key, required this.newsBloc});

  final NewsBloc newsBloc;

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: widget.newsBloc..add(const GetNewsEvent()),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: BlocBuilder<NewsBloc, NewsState>(
            builder: (context, state) {
              if (state is NewsLoading || state is NewsInitial) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is NewsFailure) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Ошибка: ${state.message}'),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () =>
                            widget.newsBloc.add(const GetNewsEvent()),
                        child: const Text('Повторить'),
                      ),
                    ],
                  ),
                );
              }

              if (state is NewsSuccess) {
                final articles = state.news.where((item) {
                  final title = (item.title ?? '').toLowerCase();
                  return title.contains(_searchQuery.toLowerCase());
                }).toList();

                return RefreshIndicator(
                  onRefresh: () async =>
                      widget.newsBloc.add(const GetNewsEvent()),
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      TextField(
                        onChanged: (value) =>
                            setState(() => _searchQuery = value),
                        decoration: InputDecoration(
                          hintText: 'Search here...',
                          filled: true,
                          fillColor: const Color(0xFFF2F2F2),
                          suffixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'My news',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: articles.length,
                        gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 20,
                          crossAxisSpacing: 16,
                          childAspectRatio: 0.48,
                        ),
                        itemBuilder: (context, index) {
                          return _NewsCard(article: articles[index]);
                        },
                      ),
                    ],
                  ),
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}

class _NewsCard extends StatelessWidget {
  const _NewsCard({required this.article});

  final NewsArticleEntity article;

  @override
  Widget build(BuildContext context) {
    final hasImage =
        article.urlToImage != null && article.urlToImage!.isNotEmpty;
    final date = (article.publishedAt ?? '').split('T').first;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => NewsDetailPage(article: article),
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Container(
                width: double.infinity,
                color: Colors.grey.shade200,
                child: hasImage
                    ? Image.network(
                  article.urlToImage!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                  const Icon(Icons.article_outlined, size: 36),
                )
                    : const Icon(Icons.article_outlined, size: 36),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            article.title ?? 'No title',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 2),
          Text(
            article.author ?? 'Unknown author',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 4),
          Text(
            article.description ?? 'No description',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 11, color: Colors.grey.shade800),
          ),
          const SizedBox(height: 4),
          Text(
            date,
            style: TextStyle(fontSize: 10, color: Colors.grey.shade500),
          ),
        ],
      ),
    );
  }
}
