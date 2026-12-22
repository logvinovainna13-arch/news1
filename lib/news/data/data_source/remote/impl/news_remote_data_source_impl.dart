import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:news1/news/data/data_source/model/news_article_model.dart';
import 'package:news1/news/data/data_source/remote/api/news_remote_data_source.dart';

abstract final class _ApiPath {
  static const String news = "/v2/everything?sortBy=publishedAt";
  static const String apiKey = "b5147d40be1e4a0cace95430cc2493d1";
}

@LazySingleton(as: NewsRemoteDataSource)
class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  const NewsRemoteDataSourceImpl({required this.dio});

  final Dio dio;

  @override
  Future<List<NewsArticleModel>> getNewsArticles({String query = ''}) async {
    final response = await dio.get(
      _ApiPath.news,
      queryParameters: {
        "q": query.isEmpty ? "news" : query,
        "apiKey": _ApiPath.apiKey,
      },
    );
    return NewsArticleModel.fromJsonList(response.data["articles"]);
  }
}

