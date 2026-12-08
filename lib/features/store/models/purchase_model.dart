/// Result of a completed purchase.
class PurchaseModel {
  const PurchaseModel({
    required this.planId,
    required this.minutesAdded,
    required this.minutesLeft,
  });

  factory PurchaseModel.fromJson(Map<String, dynamic> json) => PurchaseModel(
    planId: json['plan_id'] as String,
    minutesAdded: (json['minutes_added'] as num).toInt(),
    minutesLeft: (json['minutes_left'] as num).toInt(),
  );

  final String planId;
  final int minutesAdded;
  final int minutesLeft;

  Map<String, dynamic> toJson() => {
    'plan_id': planId,
    'minutes_added': minutesAdded,
    'minutes_left': minutesLeft,
  };

  PurchaseModel copyWith({String? planId, int? minutesAdded, int? minutesLeft}) => PurchaseModel(
    planId: planId ?? this.planId,
    minutesAdded: minutesAdded ?? this.minutesAdded,
    minutesLeft: minutesLeft ?? this.minutesLeft,
  );
}
