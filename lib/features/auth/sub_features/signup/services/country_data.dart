import 'package:vanglish/core/constants/app_assets.dart';
import 'package:vanglish/features/auth/sub_features/signup/models/country_model.dart';

/// Countries offered on the sign-up form.
abstract final class CountryData {
  static const CountryModel bangladesh = CountryModel(
    code: 'BD',
    name: 'Bangladesh',
    dialCode: '+880',
    flagEmoji: '🇧🇩',
    flagAsset: AppImages.flagBangladesh,
  );

  static const List<CountryModel> countries = [
    bangladesh,
    CountryModel(code: 'IN', name: 'India', dialCode: '+91', flagEmoji: '🇮🇳'),
    CountryModel(code: 'PK', name: 'Pakistan', dialCode: '+92', flagEmoji: '🇵🇰'),
    CountryModel(code: 'SA', name: 'Saudi Arabia', dialCode: '+966', flagEmoji: '🇸🇦'),
    CountryModel(code: 'AE', name: 'United Arab Emirates', dialCode: '+971', flagEmoji: '🇦🇪'),
    CountryModel(code: 'GB', name: 'United Kingdom', dialCode: '+44', flagEmoji: '🇬🇧'),
    CountryModel(code: 'US', name: 'United States', dialCode: '+1', flagEmoji: '🇺🇸'),
    CountryModel(code: 'MY', name: 'Malaysia', dialCode: '+60', flagEmoji: '🇲🇾'),
  ];
}
