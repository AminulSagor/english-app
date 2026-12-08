import 'package:get/get.dart';

import 'package:vanglish/core/network/api_error_handler.dart';
import 'package:vanglish/core/utils/app_snackbar.dart';
import 'package:vanglish/features/store/_widgets/confirm_purchase_sheet.dart';
import 'package:vanglish/features/store/_widgets/processing_payment_dialog.dart';
import 'package:vanglish/features/store/models/plan_model.dart';
import 'package:vanglish/features/store/services/store_mock_data.dart';
import 'package:vanglish/features/store/services/store_service.dart';

/// "Pricing Plans": pick a pack, confirm, pay.
class PricingController extends GetxController {
  PricingController(this._service);

  final StoreService _service;

  final isLoading = false.obs;
  final isPurchasing = false.obs;
  final plans = <PlanModel>[].obs;

  /// Placeholder rows while loading so the skeleton has a shape.
  List<PlanModel> get visiblePlans => isLoading.value ? StoreMockData.plans : plans;

  @override
  void onInit() {
    super.onInit();
    fetchPlans();
  }

  Future<void> fetchPlans() async {
    isLoading.value = true;
    try {
      final result = await ApiErrorHandler.call(_service.getPlans);
      if (result.isSuccess) plans.assignAll(result.data ?? const []);
    } finally {
      isLoading.value = false;
    }
  }

  void choose(PlanModel plan) => Get.bottomSheet<void>(
    ConfirmPurchaseSheet(
      plan: plan,
      onConfirm: () => _purchase(plan),
      onCancel: () => Get.back<void>(),
    ),
    isScrollControlled: true,
  );

  Future<void> _purchase(PlanModel plan) async {
    if (isPurchasing.value) return;
    Get.back<void>(); // close the sheet
    isPurchasing.value = true;
    Get.dialog<void>(const ProcessingPaymentDialog(), barrierDismissible: false);
    try {
      final result = await ApiErrorHandler.call(() => _service.purchase(plan));
      Get.back<void>(); // close the dialog
      if (!result.isSuccess) return;
      Get.back<void>();
      AppSnackbar.success('${plan.minutes} minutes added to your account.');
    } finally {
      isPurchasing.value = false;
    }
  }
}
