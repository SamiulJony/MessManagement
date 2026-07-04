class MealModel {
  final int? id;
  final int memberId;
  final String date; // yyyy-MM-dd
  final double breakfast;
  final double lunch;
  final double dinner;

  MealModel({
    this.id,
    required this.memberId,
    required this.date,
    this.breakfast = 0,
    this.lunch = 0,
    this.dinner = 0,
  });

  double get total => breakfast + lunch + dinner;

  factory MealModel.fromMap(Map<String, dynamic> map) => MealModel(
        id: map["id"] as int?,
        memberId: map["memberId"] as int,
        date: (map["date"] ?? "") as String,
        breakfast: (map["breakfast"] as num?)?.toDouble() ?? 0,
        lunch: (map["lunch"] as num?)?.toDouble() ?? 0,
        dinner: (map["dinner"] as num?)?.toDouble() ?? 0,
      );

  Map<String, dynamic> toMap() => {
        if (id != null) "id": id,
        "memberId": memberId,
        "date": date,
        "breakfast": breakfast,
        "lunch": lunch,
        "dinner": dinner,
      };
}
