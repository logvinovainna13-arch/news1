import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news1/core/di/service_locator.dart';
import 'package:news1/news/domain/entity/news_article_entity.dart';
import 'package:news1/news/ui/bloc/news_bloc.dart';
import 'package:news1/news/ui/bloc/news_event.dart';
import 'package:news1/news/ui/bloc/news_state.dart';
import 'package:news1/news/ui/page/news_detail_page.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<NewsBloc>()..add(const GetNewsEvent()),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Builder(
            builder: (context) {
              return BlocBuilder<NewsBloc, NewsState>(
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
                            onPressed: () => context.read<NewsBloc>().add(
                              GetNewsEvent(query: _searchController.text),
                            ),
                            child: const Text('Повторить'),
                          ),
                        ],
                      ),
                    );
                  }

                  if (state is NewsSuccess) {
                    final articles = state.news;

                    return RefreshIndicator(
                      onRefresh: () async => context.read<NewsBloc>().add(
                        GetNewsEvent(query: _searchController.text),
                      ),
                      child: ListView(
                        padding: const EdgeInsets.all(20),
                        children: [
                          TextField(
                            controller: _searchController,
                            decoration: InputDecoration(
                              hintText: 'Search here...',
                              filled: true,
                              fillColor: const Color(0xFFF2F2F2),
                              suffixIcon: IconButton(
                                icon: const Icon(Icons.search),
                                onPressed: () {
                                  context.read<NewsBloc>().add(
                                    GetNewsEvent(
                                      query: _searchController.text,
                                    ),
                                  );
                                },
                              ),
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
              );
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

    return InkWell(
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
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.grey.shade200,
              ),
              clipBehavior: Clip.antiAlias,
              child: hasImage
                  ? Image.network(
                article.urlToImage!,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) =>
                const Icon(Icons.article_outlined, size: 40),
              )
                  : const Icon(Icons.article_outlined, size: 40),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            article.title ?? 'No title',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            article.author ?? 'Unknown author',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}
