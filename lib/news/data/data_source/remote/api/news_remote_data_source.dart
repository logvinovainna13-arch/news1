import 'package:news1/news/data/data_source/model/news_article_model.dart';

abstract class NewsRemoteDataSource {
  Future<List<NewsArticleModel>> getNewsArticles({String query = ''});
}
