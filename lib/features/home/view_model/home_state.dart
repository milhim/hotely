part of 'home_cubit.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<HotelModel> hotels;
  final List<String> excludedHotels;
  final bool hasMore;
  final bool isLoadingMore;
  final List<AutoCompleteItem> suggestions;
  final Set<String> autoCompleteTypes; // byCity/byState/byCountry selections
  final String? currentSearchType; // citySearch/stateSearch/countrySearch/hotelIdSearch
  final List<String>? currentSearchQuery;
  final bool? isLoadingAutoComplete;

  HomeLoaded({
    required this.hotels,
    required this.excludedHotels,
    this.hasMore = false,
    this.isLoadingMore = false,
    this.suggestions = const [],
    this.autoCompleteTypes = const {"byCity", "byState", "byCountry"},
    this.currentSearchType,
    this.currentSearchQuery,
    this.isLoadingAutoComplete,
  });

  HomeLoaded copyWith({
    List<HotelModel>? hotels,
    List<String>? excludedHotels,
    bool? hasMore,
    bool? isLoadingMore,
    List<AutoCompleteItem>? suggestions,
    Set<String>? autoCompleteTypes,
    String? currentSearchType,
    List<String>? currentSearchQuery,
    bool? isLoadingAutoComplete,
  }) {
    return HomeLoaded(
      hotels: hotels ?? this.hotels,
      excludedHotels: excludedHotels ?? this.excludedHotels,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      suggestions: suggestions ?? this.suggestions,
      autoCompleteTypes: autoCompleteTypes ?? this.autoCompleteTypes,
      currentSearchType: currentSearchType ?? this.currentSearchType,
      currentSearchQuery: currentSearchQuery ?? this.currentSearchQuery,
      isLoadingAutoComplete: isLoadingAutoComplete ?? this.isLoadingAutoComplete,
    );
  }
}

class HomeError extends HomeState {
  final String message;
  HomeError({required this.message});
}
