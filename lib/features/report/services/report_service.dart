import 'package:vanglish/core/config/env_config.dart';
import 'package:vanglish/core/constants/api_endpoints.dart';
import 'package:vanglish/core/constants/app_constants.dart';
import 'package:vanglish/core/network/api_client.dart';
import 'package:vanglish/features/report/models/report_request_model.dart';

/// Sends message and room reports.
class ReportService {
  ReportService(this._api);

  final ApiClient _api;

  Future<void> submitReport(ReportRequestModel request) async {
    if (EnvConfig.useMockData) {
      await Future<void>.delayed(AppConstants.mockDelay);
      return;
    }
    await _api.post(ApiEndpoints.reports, data: request.toJson());
  }
}
