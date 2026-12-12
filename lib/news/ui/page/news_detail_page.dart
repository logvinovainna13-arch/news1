import 'package:flutter/material.dart';
import 'package:news1/news/domain/entity/news_article_entity.dart';

class NewsDetailPage extends StatelessWidget {
  const NewsDetailPage({super.key, required this.article});

  final NewsArticleEntity article;

  @override
  Widget build(BuildContext context) {
    final hasImage =
        article.urlToImage != null && article.urlToImage!.isNotEmpty;
    final date = (article.publishedAt ?? '').split('T').first;

    return Scaffold(
      backgroundColor: const Color(0xFF9E9E9E),
      body: SafeArea(
        bottom: false,
        child: Container(
          margin: const EdgeInsets.only(top: 16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      // Картинка новости
                      Container(
                        width: 155,
                        height: 215,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.grey.shade200,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.15),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: hasImage
                            ? Image.network(
                          article.urlToImage!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                          const Icon(Icons.article_outlined, size: 48),
                        )
                            : const Icon(Icons.article_outlined, size: 48),
                      ),
                      const SizedBox(height: 20),

                      // Заголовок
                      Text(
                        article.title ?? 'No title',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),

                      // Автор
                      Text(
                        article.author ?? 'Unknown author',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Разделитель и дата публикации
                      const Divider(),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Published:',
                              style: TextStyle(color: Colors.grey),
                            ),
                            Text(
                              date.isEmpty ? 'Unknown' : date,
                              style:
                              const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      const Divider(),
                      const SizedBox(height: 16),

                      // Описание
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Description',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          article.description ?? 'No description',
                          style: const TextStyle(fontSize: 14, height: 1.4),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Полный текст (Content)
                      if (article.content != null &&
                          article.content!.isNotEmpty) ...[
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Content',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            article.content!,
                            style: const TextStyle(fontSize: 14, height: 1.5),
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],

                      // Ссылка на источник
                      if (article.url != null && article.url!.isNotEmpty)
                        Align(
                          alignment: Alignment.centerLeft,
                          child: SelectableText(
                            article.url!,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.blue,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),

              // Кнопка "Назад"
              Padding(
                padding: const EdgeInsets.all(16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, size: 26),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
