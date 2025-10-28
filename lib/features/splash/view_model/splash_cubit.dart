import 'package:bloc/bloc.dart';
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
    return false;
  }
}
