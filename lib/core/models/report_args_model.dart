/// What is being reported.
enum ReportTarget { message, room }

/// Passed to the report flow so it knows what to report and where to return.
class ReportArgsModel {
  const ReportArgsModel({
    required this.target,
    required this.targetId,
    required this.roomName,
    this.reportedUserName,
  });

  final ReportTarget target;

  /// Message id or room id.
  final String targetId;
  final String roomName;

  /// Author of a reported message.
  final String? reportedUserName;
}
