import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotely/core/utils/logger.dart';

class AppObserver extends BlocObserver {
  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);
    Logger.i(
      'State changed → ${bloc.runtimeType}: $change',
    );
  }

  @override
  void onClose(BlocBase bloc) {
    super.onClose(bloc);
    Logger.i('Bloc closed → ${bloc.runtimeType}');
  }
}
