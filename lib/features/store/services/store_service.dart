import 'package:vanglish/core/config/env_config.dart';
import 'package:vanglish/core/constants/api_endpoints.dart';
import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/network/api_client.dart';
import 'package:vanglish/features/store/models/plan_model.dart';
import 'package:vanglish/features/store/models/purchase_model.dart';
import 'package:vanglish/features/store/services/store_mock_data.dart';

/// Minute packs and purchases.
class StoreService {
  StoreService(this._api);

  final ApiClient _api;

  bool get _mock => EnvConfig.useMockData;

  Future<List<PlanModel>> getPlans() async {
    if (_mock) {
      await Future<void>.delayed(AppConstants.mockDelay);
      return StoreMockData.plans;
    }
    final json = await _api.get(ApiEndpoints.plans);
    return (json as List<dynamic>)
        .map((e) => PlanModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<PurchaseModel> purchase(PlanModel plan) async {
    if (_mock) {
      await Future<void>.delayed(AppConstants.mockDelay * 2);
      StoreMockData.minutesLeft += plan.minutes;
      return PurchaseModel(
        planId: plan.id,
        minutesAdded: plan.minutes,
        minutesLeft: StoreMockData.minutesLeft,
      );
    }
    final json = await _api.post(ApiEndpoints.purchases, data: {'plan_id': plan.id});
    return PurchaseModel.fromJson(json as Map<String, dynamic>);
  }
}
