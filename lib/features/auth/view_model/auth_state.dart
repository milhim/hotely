part of 'auth_cubit.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class GoogleAuthLoading extends AuthState {}

final class GoogleAuthSuccess extends AuthState {
  final UserModel userModel;

  GoogleAuthSuccess({required this.userModel});
}

final class GoogleAuthFailure extends AuthState {
  final String message;
  GoogleAuthFailure({required this.message});
}

final class LogoutLoading extends AuthState {}

final class LogoutSuccess extends AuthState {}

final class LogoutFailure extends AuthState {}
