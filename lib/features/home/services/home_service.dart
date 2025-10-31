import 'package:hotely/core/exception/app_exception.dart';
import 'package:hotely/core/services/api_service.dart';
import 'package:hotely/core/utils/api_constants.dart';
import 'package:hotely/core/utils/logger.dart';
import 'package:hotely/features/home/models/hotel_search_response.dart';

class HomeService {
  HomeService._internal();

  static final HomeService _instance = HomeService._internal();

  factory HomeService() => _instance;

  final ApiService _apiService = ApiService();

  Future<HotelSearchResponse> searchHotels({
    required String query,
    String currency = "USD",
    int limit = 5,
    List<String>? excludedHotels,
  }) async {
    final Map<String, dynamic> body = {
      "action": K_LIST_HOTELS_ACTION,
      "getSearchResultListOfHotels": {
        "searchCriteria": {
          "checkIn": "2026-07-11",
          "checkOut": "2026-07-12",
          "rooms": 1,
          "adults": 2,
          "children": 0,
          "searchType": "hotelIdSearch",
          "searchQuery": excludedHotels != null && excludedHotels.isNotEmpty ? [excludedHotels.first] : ["qyhZqzVt"],
          "accommodation": ["all"],
          "arrayOfExcludedSearchType": ["street"],
          "highPrice": "3000000",
          "lowPrice": "0",
          "limit": limit,
          "preloaderList": [],
          "currency": currency,
          "rid": 0
        }
      }
    };

    try {
      final HotelSearchResponse response = await _apiService.post<HotelSearchResponse>(
        data: body,
        fromJson: (json) => HotelSearchResponse.fromJson(json),
      );
      return response;
    } on ApiException catch (e) {
      Logger.e("searchHotels - ${e.message}");
      throw HomeException(message: e.message);
    } catch (e) {
      Logger.e("searchHotels - ${e.toString()}");
      throw HomeException(message: e.toString());
    }
  }
}
