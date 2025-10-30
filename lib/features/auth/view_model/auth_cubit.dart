import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hotely/core/services/shared_pref_service.dart';
import 'package:hotely/core/utils/constants.dart';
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
      // Implementation will use GoogleSignIn + FirebaseAuth
      UserCredential userCredential = await _authService.signInWithGoogle();
      UserModel userModel = UserModel.fromFirebaseUser(userCredential.user!);
      //cache user data
      await SharedPref.instance.setObject(K_USER_MODEL_KEY, userModel.toJson());
      emit(GoogleAuthSuccess(
        userModel: userModel,
      ));
    } catch (e) {
      emit(GoogleAuthFailure(message: 'Google sign-in failed'));
    }
  }
}
