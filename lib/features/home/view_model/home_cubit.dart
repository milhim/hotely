import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotely/core/exception/app_exception.dart';
import 'package:hotely/core/utils/logger.dart';
import 'package:hotely/features/home/models/hotel_model.dart';
import 'package:hotely/features/home/services/home_service.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  final HomeService _homeService = HomeService();

  Future<void> searchHotels(String query) async {
    emit(HomeLoading());
    try {
      final List<HotelModel> hotels = await _homeService.searchHotels(query: query.trim());
      emit(HomeLoaded(hotels: hotels));
    } on HomeException catch (e) {
      Logger.e(e.message.toString());
      emit(HomeError(message: e.message));
    } catch (e) {
      Logger.e(e.toString());
      emit(HomeError(message: "Unexpected error occurred!"));
    }
  }
}
