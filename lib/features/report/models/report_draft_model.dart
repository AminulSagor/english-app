import 'package:vanglish/core/models/report_args_model.dart';
import 'package:vanglish/features/report/models/report_category.dart';

/// Passed from the type screen to the details screen.
class ReportDraftModel {
  const ReportDraftModel({required this.args, required this.category});

  final ReportArgsModel args;
  final ReportCategory category;
}
