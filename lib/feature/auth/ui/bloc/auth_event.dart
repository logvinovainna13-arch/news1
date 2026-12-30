import 'package:equatable/equatable.dart';
import 'package:news1/news/ui/bloc/news_event.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class LoginEvent extends AuthEvent {
  const LoginEvent({required this.login, required this.password});

  final String login;
  final String password;
}