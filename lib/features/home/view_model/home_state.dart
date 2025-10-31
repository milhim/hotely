part of 'home_cubit.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<HotelModel> hotels;
  final List<String> excludedHotels;
  final bool hasMore;
  final bool isLoadingMore;

  HomeLoaded({
    required this.hotels,
    required this.excludedHotels,
    this.hasMore = false,
    this.isLoadingMore = false,
  });

  HomeLoaded copyWith({
    List<HotelModel>? hotels,
    List<String>? excludedHotels,
    bool? hasMore,
    bool? isLoadingMore,
  }) {
    return HomeLoaded(
      hotels: hotels ?? this.hotels,
      excludedHotels: excludedHotels ?? this.excludedHotels,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class HomeError extends HomeState {
  final String message;
  HomeError({required this.message});
}


