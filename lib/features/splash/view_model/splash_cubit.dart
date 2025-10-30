import 'package:bloc/bloc.dart';
import 'package:hotely/core/services/shared_pref_service.dart';
import 'package:hotely/core/utils/constants.dart';
import 'package:hotely/features/auth/models/user_model.dart';
import 'package:meta/meta.dart';

part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(SplashInitial());

  Future<void> checkAuth() async {
    await Future.delayed(const Duration(seconds: 2));

    bool isUserLoggedIn = await _checkIfUserLoggedIn();

    if (isUserLoggedIn) {
      emit(SplashNavigateToHome());
    } else {
      emit(SplashNavigateToAuth());
    }
  }

  Future<bool> _checkIfUserLoggedIn() async {
    final user = SharedPref.instance.getObject<UserModel>(K_USER_MODEL_KEY, UserModel.fromJson);
    if (user != null) {
      return true;
    }
    return false;
  }
}
