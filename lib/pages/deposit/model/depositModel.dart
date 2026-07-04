class DepositModel {
  final int? id;
  final int memberId;
  final double amount;
  final String date; // yyyy-MM-dd
  final String note;

  DepositModel({
    this.id,
    required this.memberId,
    required this.amount,
    required this.date,
    this.note = "",
  });

  factory DepositModel.fromMap(Map<String, dynamic> map) => DepositModel(
        id: map["id"] as int?,
        memberId: map["memberId"] as int,
        amount: (map["amount"] as num?)?.toDouble() ?? 0,
        date: (map["date"] ?? "") as String,
        note: (map["note"] ?? "") as String,
      );

  Map<String, dynamic> toMap() => {
        if (id != null) "id": id,
        "memberId": memberId,
        "amount": amount,
        "date": date,
        "note": note,
      };
}
