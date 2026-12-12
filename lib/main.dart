import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news1/news/data/data_source/remote/api/news_remote_data_source.dart';
import 'package:news1/news/data/data_source/remote/impl/news_remote_data_source_impl.dart';
import 'package:news1/news/data/repo_impl/news_repo_impl.dart';
import 'package:news1/news/domain/repo/news_repo.dart';
import 'package:news1/news/domain/useCase/get_news_articles_use_case.dart';
import 'package:news1/news/ui/bloc/news_bloc.dart';
import 'package:news1/news/ui/page/news_page.dart';

void main() {
  final dio = Dio(
  BaseOptions(
  baseUrl: "https://newsapi.org",
  connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
  ),
  );


  final NewsRemoteDataSource dataSource = NewsRemoteDataSourceImpl(dio: dio);
  final NewsRepo repo = NewsRepoImpl(dataSource: dataSource);
  final GetNewsArticlesUseCase useCase = GetNewsArticlesUseCase(repo: repo);
  final NewsBloc bloc = NewsBloc(getNewsArticlesUseCase: useCase);

  runApp(MyApp(bloc: bloc));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.bloc});

  final NewsBloc bloc;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: NewsPage(newsBloc: bloc),
    );
  }
}
