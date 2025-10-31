import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotely/core/exception/app_exception.dart';
import 'package:hotely/core/utils/logger.dart';
import 'package:hotely/features/home/models/hotel_model.dart';
import 'package:hotely/features/home/models/auto_complete_models.dart';
import 'package:hotely/features/home/services/home_service.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  final HomeService _homeService = HomeService();
  Timer? _debounce;

  Future<void> searchHotels(String query) async {
    emit(HomeLoading());
    try {
      final response = await _homeService.searchHotels(query: query.trim());
      emit(HomeLoaded(
        hotels: response.hotels,
        excludedHotels: response.excludedHotels,
        hasMore: response.excludedHotels.isNotEmpty,
        currentSearchType: 'hotelIdSearch',
        currentSearchQuery: [query.trim()],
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
        query: "",
        excludedHotels: currentState.excludedHotels,
      );

      final updatedHotels = [...currentState.hotels, ...response.hotels];
      final hasMore = response.excludedHotels.isNotEmpty;

      emit(HomeLoaded(
        hotels: updatedHotels,
        excludedHotels: response.excludedHotels,
        hasMore: hasMore,
        isLoadingMore: false,
        currentSearchType: currentState.currentSearchType,
        currentSearchQuery: currentState.currentSearchQuery,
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

  void setAutoCompleteTypes({required String type, required bool enabled}) {
    final s = state;
    if (s is! HomeLoaded) return;
    final updated = Set<String>.from(s.autoCompleteTypes);
    if (enabled) {
      updated.add(type);
    } else {
      updated.remove(type);
    }
    emit(s.copyWith(autoCompleteTypes: updated));
  }

  Future<void> onSearchTextChanged(String input) async {
    final s = state;
    if (s is! HomeLoaded) return;
    if (input.trim().length < 3) {
      emit(s.copyWith(suggestions: []));
      return;
    }
    try {
      emit(s.copyWith(isLoadingAutoComplete: true));
      final types = s.autoCompleteTypes.toList();
      final List<AutoCompleteItem> items = await _homeService.searchAutoComplete(
        inputText: input.trim(),
        searchTypes: types.isEmpty ? ["byCity", "byState", "byCountry"] : types,
      );
      emit((state as HomeLoaded).copyWith(suggestions: items, isLoadingAutoComplete: false));
    } catch (e) {
      emit(s.copyWith(isLoadingAutoComplete: false));
      Logger.e(e.toString());
    }
  }

  Future<void> selectSuggestion(AutoCompleteItem item) async {
    emit(HomeLoading());
    try {
      final response = await _homeService.searchHotels(
        query: '',
        searchType: item.searchType,
        searchQuery: item.searchQuery,
      );
      emit(HomeLoaded(
        hotels: response.hotels,
        excludedHotels: response.excludedHotels,
        hasMore: response.excludedHotels.isNotEmpty,
        suggestions: [],
        currentSearchType: item.searchType,
        currentSearchQuery: item.searchQuery,
      ));
    } on HomeException catch (e) {
      Logger.e(e.message.toString());
      emit(HomeError(message: e.message));
    } catch (e) {
      Logger.e(e.toString());
      emit(HomeError(message: "Unexpected error occurred!"));
    }
  }
}
