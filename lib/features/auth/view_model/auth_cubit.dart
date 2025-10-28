import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  Future<void> signInWithGoogle() async {
    emit(GoogleAuthLoading());
    try {
      // Implementation will use GoogleSignIn + FirebaseAuth
      await Future.delayed(const Duration(milliseconds: 600));
      emit(GoogleAuthSuccess());
    } catch (e) {
      emit(GoogleAuthFailure(message: 'Google sign-in failed'));
    }
  }
}
