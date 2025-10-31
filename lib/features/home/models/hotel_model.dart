class HotelModel {
  final String id;
  final String name;
  final String city;
  final String state;
  final String country;
  final String imageUrl;
  final double priceMinAmount;
  final String currencySymbol;

  HotelModel({
    required this.id,
    required this.name,
    required this.city,
    required this.state,
    required this.country,
    required this.imageUrl,
    required this.priceMinAmount,
    required this.currencySymbol,
  });

  factory HotelModel.fromJson(Map<String, dynamic> json) {
    final String id = (json['propertyCode'] ?? json['hotelId'] ?? json['id'] ?? '').toString();
    final String name = (json['propertyName'] ?? json['hotelName'] ?? json['name'] ?? 'Unnamed Hotel').toString();
    final Map<String, dynamic>? address = json['propertyAddress'] as Map<String, dynamic>?;
    final String city = (address != null ? address['city'] : json['city'])?.toString() ?? '';
    final String state = (address != null ? address['state'] : json['state'])?.toString() ?? '';
    final String country = (address != null ? address['country'] : json['country'])?.toString() ?? '';
    final Map<String, dynamic>? img = json['propertyImage'] as Map<String, dynamic>?;
    final String image =
        (img != null ? (img['fullUrl'] ?? '') : (json['coverImage'] ?? json['image'] ?? '')).toString();
    final Map<String, dynamic>? minPrice = json['propertyMinPrice'] as Map<String, dynamic>?;
    final double price = _toDouble(minPrice != null ? minPrice['amount'] : null);
    final String symbol = (minPrice != null ? (minPrice['currencySymbol'] ?? '') : '').toString();

    return HotelModel(
      id: id,
      name: name,
      city: city,
      state: state,
      country: country,
      imageUrl: image,
      priceMinAmount: price,
      currencySymbol: symbol.isEmpty ? ' ' : symbol,
    );
  }

  static double _toDouble(dynamic v) {
    if (v == null) return 0.0;
    if (v is num) return v.toDouble();
    final s = v.toString();
    return double.tryParse(s) ?? 0.0;
  }
}
