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
      final response = await _homeService.searchHotels(query: query.trim());
      emit(HomeLoaded(
        hotels: response.hotels,
        excludedHotels: response.excludedHotels,
        hasMore: response.excludedHotels.isNotEmpty,
      ));
    } on HomeException catch (e) {
      Logger.e(e.message.toString());
      emit(HomeError(message: e.message));
    } catch (e) {
      Logger.e(e.toString());
      emit(HomeError(message: "Unexpected error occurred!"));
    }
  }

  Future<void> loadMore() async {
    final currentState = state;
    if (currentState is! HomeLoaded) return;
    if (!currentState.hasMore || currentState.isLoadingMore) return;

    emit(currentState.copyWith(isLoadingMore: true));

    try {
      final response = await _homeService.searchHotels(
        query: "qyhZqzVt",
        excludedHotels: currentState.excludedHotels,
      );

      final updatedHotels = [...currentState.hotels, ...response.hotels];
      final hasMore = response.excludedHotels.isNotEmpty;

      emit(HomeLoaded(
        hotels: updatedHotels,
        excludedHotels: response.excludedHotels,
        hasMore: hasMore,
        isLoadingMore: false,
      ));
    } on HomeException catch (e) {
      Logger.e(e.message.toString());
      emit(currentState.copyWith(isLoadingMore: false));
      emit(HomeError(message: e.message));
    } catch (e) {
      Logger.e(e.toString());
      emit(currentState.copyWith(isLoadingMore: false));
      emit(HomeError(message: "Unexpected error occurred!"));
    }
  }
}
