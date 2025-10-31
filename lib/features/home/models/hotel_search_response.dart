import 'package:hotely/features/home/models/hotel_model.dart';

class HotelSearchResponse {
  final List<HotelModel> hotels;
  final List<String> excludedHotels;

  HotelSearchResponse({
    required this.hotels,
    required this.excludedHotels,
  });

  factory HotelSearchResponse.fromJson(Map<String, dynamic> json) {
    final List<dynamic> hotelList = (json['arrayOfHotelList'] ?? []) as List<dynamic>;
    final List<dynamic> excludedList = (json['arrayOfExcludedHotels'] ?? []) as List<dynamic>;

    return HotelSearchResponse(
      hotels: hotelList
          .map((e) => HotelModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      excludedHotels: excludedList.map((e) => e.toString()).toList(),
    );
  }
}

