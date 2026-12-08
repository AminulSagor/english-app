/// A minutes pack sold in the store.
class PlanModel {
  const PlanModel({
    required this.id,
    required this.name,
    required this.price,
    required this.minutes,
    required this.tagline,
    this.features = const [],
    this.isPopular = false,
    this.currency = 'BDT',
  });

  factory PlanModel.fromJson(Map<String, dynamic> json) => PlanModel(
    id: json['id'] as String,
    name: json['name'] as String,
    price: (json['price'] as num).toInt(),
    minutes: (json['minutes'] as num).toInt(),
    tagline: json['tagline'] as String? ?? '',
    features: (json['features'] as List<dynamic>? ?? const []).cast<String>(),
    isPopular: json['is_popular'] as bool? ?? false,
    currency: json['currency'] as String? ?? 'BDT',
  );

  final String id;
  final String name;
  final int price;
  final int minutes;
  final String tagline;
  final List<String> features;
  final bool isPopular;
  final String currency;

  String get priceLabel => '৳$price';

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'price': price,
    'minutes': minutes,
    'tagline': tagline,
    'features': features,
    'is_popular': isPopular,
    'currency': currency,
  };

  PlanModel copyWith({
    String? id,
    String? name,
    int? price,
    int? minutes,
    String? tagline,
    List<String>? features,
    bool? isPopular,
    String? currency,
  }) => PlanModel(
    id: id ?? this.id,
    name: name ?? this.name,
    price: price ?? this.price,
    minutes: minutes ?? this.minutes,
    tagline: tagline ?? this.tagline,
    features: features ?? this.features,
    isPopular: isPopular ?? this.isPopular,
    currency: currency ?? this.currency,
  );
}
