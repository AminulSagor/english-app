import 'package:vanglish/core/models/report_args_model.dart';
import 'package:vanglish/features/report/models/report_category.dart';

/// Body of `POST /reports`.
class ReportRequestModel {
  const ReportRequestModel({
    required this.target,
    required this.targetId,
    required this.category,
    this.details = '',
    this.reportedUserName,
  });

  factory ReportRequestModel.fromJson(Map<String, dynamic> json) => ReportRequestModel(
    target: json['target_type'] == ReportTarget.room.name
        ? ReportTarget.room
        : ReportTarget.message,
    targetId: json['target_id'].toString(),
    category: ReportCategory.fromApi(json['category'] as String?),
    details: json['details'] as String? ?? '',
    reportedUserName: json['reported_user_name'] as String?,
  );

  final ReportTarget target;
  final String targetId;
  final ReportCategory category;
  final String details;
  final String? reportedUserName;

  Map<String, dynamic> toJson() => {
    'target_type': target.name,
    'target_id': targetId,
    'category': category.apiValue,
    'details': details,
    'reported_user_name': ?reportedUserName,
  };

  ReportRequestModel copyWith({
    ReportTarget? target,
    String? targetId,
    ReportCategory? category,
    String? details,
    String? reportedUserName,
  }) => ReportRequestModel(
    target: target ?? this.target,
    targetId: targetId ?? this.targetId,
    category: category ?? this.category,
    details: details ?? this.details,
    reportedUserName: reportedUserName ?? this.reportedUserName,
  );
}
