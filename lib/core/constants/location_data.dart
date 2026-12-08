/// Countries, and Bangladesh divisions/districts, for location pickers.
/// Replace with an API list when the backend provides one.
abstract final class LocationData {
  static const String bangladesh = 'Bangladesh';

  static const List<String> countries = [
    bangladesh,
    'India',
    'United Kingdom',
    'United States',
    'Canada',
    'Australia',
  ];

  static const Map<String, List<String>> bdDistricts = {
    'Dhaka': ['Dhaka', 'Gazipur', 'Narayanganj', 'Tangail'],
    'Chattogram': ['Chattogram', "Cox's Bazar", 'Cumilla'],
    'Rajshahi': ['Rajshahi', 'Bogura', 'Pabna'],
    'Khulna': ['Khulna', 'Jashore', 'Kushtia'],
    'Sylhet': ['Sylhet', 'Moulvibazar', 'Habiganj'],
    'Barishal': ['Barishal', 'Patuakhali', 'Bhola'],
    'Rangpur': ['Rangpur', 'Dinajpur', 'Kurigram'],
    'Mymensingh': ['Mymensingh', 'Jamalpur', 'Netrokona'],
  };

  static List<String> get divisions => bdDistricts.keys.toList();

  static List<String> districtsOf(String? division) => bdDistricts[division] ?? const [];

  /// Only Bangladesh has division/district pickers for now.
  static bool hasDivisions(String? country) => country == bangladesh;
}
