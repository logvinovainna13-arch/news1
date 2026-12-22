import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news1/news/domain/usecase/get_news_articles_use_case.dart';
import 'news_event.dart';
import 'news_state.dart';

@injectable
class NewsBloc extends Bloc<NewsEvent, NewsState> {
  NewsBloc({required this.getNewsArticlesUseCase}) : super(const NewsInitial()) {
    on<GetNewsEvent>(_getNewsEvent);
  }

  final GetNewsArticlesUseCase getNewsArticlesUseCase;

  FutureOr<void> _getNewsEvent(
      GetNewsEvent event,
      Emitter<NewsState> emit,
      ) async {
    emit(const NewsLoading());

    try {
      final list = await getNewsArticlesUseCase.call(query: event.query);
      emit(NewsSuccess(list));
    } catch (error) {
      emit(NewsFailure(error.toString()));
    }
  }
}
