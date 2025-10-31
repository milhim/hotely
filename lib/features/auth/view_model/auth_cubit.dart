import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hotely/core/exception/app_exception.dart';
import 'package:hotely/core/services/device_info_service.dart';
import 'package:hotely/core/services/shared_pref_service.dart';
import 'package:hotely/core/utils/constants.dart';
import 'package:hotely/core/utils/logger.dart';
import 'package:hotely/features/auth/models/user_model.dart';
import 'package:hotely/features/auth/services/auth_service.dart';
import 'package:meta/meta.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthService _authService = AuthService();

  AuthCubit() : super(AuthInitial());

  Future<void> signInWithGoogle() async {
    emit(GoogleAuthLoading());
    try {
      final userModel = await _authService.signInWithGoogle();
      emit(GoogleAuthSuccess(userModel: userModel!));
    } on AuthException catch (e) {
      Logger.e(e.message.toString());
      emit(GoogleAuthFailure(message: e.message));
    } catch (e) {
      Logger.e(e.toString());
      emit(GoogleAuthFailure(message: "Unexpected error occurred!"));
    }
  }

  Future<void> signOutAndClearCache() async {
    emit(LogoutLoading());
    try {
      await _authService.signOut();
      await SharedPref.instance.remove(K_USER_MODEL_KEY);
      await SharedPref.instance.remove(K_DEVICE_INFO_KEY);
      await SharedPref.instance.remove(K_VISITOR_TOKEN_KEY);
      emit(LogoutSuccess());
    } on Exception catch (e) {
      Logger.e(e.toString());
      emit(LogoutFailure());
    }
  }
}
