class AutoCompleteItem {
  final String valueToDisplay;
  final String searchType; 
  final List<String> searchQuery; 

  AutoCompleteItem({
    required this.valueToDisplay,
    required this.searchType,
    required this.searchQuery,
  });

  factory AutoCompleteItem.fromJson(Map<String, dynamic> json) {
    final String display = (json['valueToDisplay'] ?? '').toString();
    final Map<String, dynamic> searchArray = (json['searchArray'] ?? {}) as Map<String, dynamic>;
    final String type = (searchArray['type'] ?? '').toString();
    final List<dynamic> q = (searchArray['query'] ?? []) as List<dynamic>;
    return AutoCompleteItem(
      valueToDisplay: display,
      searchType: type,
      searchQuery: q.map((e) => e.toString()).toList(),
    );
  }
}

class AutoCompleteResponse {
  final List<AutoCompleteItem> byCity;
  final List<AutoCompleteItem> byState;
  final List<AutoCompleteItem> byCountry;

  AutoCompleteResponse({
    required this.byCity,
    required this.byState,
    required this.byCountry,
  });

  factory AutoCompleteResponse.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic> list = (json['autoCompleteList'] ?? {}) as Map<String, dynamic>;
    List<AutoCompleteItem> parseList(String key) {
      final Map<String, dynamic> section = (list[key] ?? {}) as Map<String, dynamic>;
      final List<dynamic> items = (section['listOfResult'] ?? []) as List<dynamic>;
      return items.map((e) => AutoCompleteItem.fromJson(e as Map<String, dynamic>)).toList();
    }

    return AutoCompleteResponse(
      byCity: parseList('byCity'),
      byState: parseList('byState'),
      byCountry: parseList('byCountry'),
    );
  }
}


