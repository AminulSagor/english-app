/// Reasons a user can pick on "Report Issue".
enum ReportCategory {
  spam('spam', 'Spam or Scam'),
  harassment('harassment', 'Harassment or Bullying'),
  hateSpeech('hate_speech', 'Hate Speech'),
  inappropriate('inappropriate', 'Inappropriate Content'),
  other('other', 'Others');

  const ReportCategory(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static ReportCategory fromApi(String? value) =>
      values.firstWhere((category) => category.apiValue == value, orElse: () => other);
}
