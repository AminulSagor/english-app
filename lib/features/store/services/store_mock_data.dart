import 'package:vanglish/features/store/models/plan_model.dart';

abstract final class StoreMockData {
  static int minutesLeft = 43;

  static const _shared = ['Available until fully used', 'HD audio and video streaming'];

  static const plans = [
    PlanModel(
      id: 'basic',
      name: 'Basic',
      price: 199,
      minutes: 180,
      tagline: 'For casual daily practice',
      features: _shared,
    ),
    PlanModel(
      id: 'pro',
      name: 'Pro',
      price: 499,
      minutes: 600,
      tagline: 'Best for regular speakers',
      features: [..._shared, 'Priority room access'],
      isPopular: true,
    ),
    PlanModel(
      id: 'premium',
      name: 'Premium',
      price: 999,
      minutes: 1500,
      tagline: 'For serious learners and hosts',
      features: [..._shared, 'Priority room access', 'Host unlimited rooms'],
    ),
  ];
}
