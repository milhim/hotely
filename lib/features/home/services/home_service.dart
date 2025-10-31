import 'package:hotely/core/exception/app_exception.dart';
import 'package:hotely/core/services/api_service.dart';
import 'package:hotely/core/utils/api_constants.dart';
import 'package:hotely/core/utils/logger.dart';
import 'package:hotely/features/home/models/hotel_search_response.dart';
import 'package:hotely/features/home/models/auto_complete_models.dart';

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
    String? searchType, // citySearch | stateSearch | countrySearch | hotelIdSearch
    List<String>? searchQuery, // for initial search types
  }) async {
    final bool useExcluded = excludedHotels != null && excludedHotels.isNotEmpty;
    final String finalSearchType =
        useExcluded ? "hotelIdSearch" : (searchType?.isNotEmpty == true ? searchType! : "hotelIdSearch");
    final List<String> finalSearchQuery = useExcluded
        ? [excludedHotels.first]
        : (searchQuery != null && searchQuery.isNotEmpty ? searchQuery : ["qyhZqzVt"]);

    final Map<String, dynamic> body = {
      "action": K_LIST_HOTELS_ACTION,
      "getSearchResultListOfHotels": {
        "searchCriteria": {
          "checkIn": "2026-07-11",
          "checkOut": "2026-07-12",
          "rooms": 1,
          "adults": 2,
          "children": 0,
          "searchType": finalSearchType,
          "searchQuery": finalSearchQuery,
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

  Future<List<AutoCompleteItem>> searchAutoComplete({
    required String inputText,
    required List<String> searchTypes, // ["byCity", "byState", "byCountry"]
    int limit = 10,
  }) async {
    final Map<String, dynamic> body = {
      "action": K_AUTO_COMPLETE_ACTION,
      "searchAutoComplete": {
        "inputText": inputText,
        "searchType": searchTypes,
        "limit": limit,
      }
    };

    try {
      final AutoCompleteResponse response = await _apiService.post<AutoCompleteResponse>(
        data: body,
        fromJson: (json) => AutoCompleteResponse.fromJson(json),
      );
      return [
        ...response.byCity,
        ...response.byState,
        ...response.byCountry,
      ];
    } on ApiException catch (e) {
      Logger.e("searchAutoComplete - ${e.message}");
      throw HomeException(message: e.message);
    } catch (e) {
      Logger.e("searchAutoComplete - ${e.toString()}");
      throw HomeException(message: e.toString());
    }
  }
}
