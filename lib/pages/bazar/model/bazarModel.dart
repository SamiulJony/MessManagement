class BazarModel {
  final int? id;
  final int? memberId; // who bought (member), may be null for external
  final String buyerName;
  final double amount;
  final String date; // yyyy-MM-dd
  final String note;

  BazarModel({
    this.id,
    this.memberId,
    this.buyerName = "",
    required this.amount,
    required this.date,
    this.note = "",
  });

  factory BazarModel.fromMap(Map<String, dynamic> map) => BazarModel(
        id: map["id"] as int?,
        memberId: map["memberId"] as int?,
        buyerName: (map["buyerName"] ?? "") as String,
        amount: (map["amount"] as num?)?.toDouble() ?? 0,
        date: (map["date"] ?? "") as String,
        note: (map["note"] ?? "") as String,
      );

  Map<String, dynamic> toMap() => {
        if (id != null) "id": id,
        "memberId": memberId,
        "buyerName": buyerName,
        "amount": amount,
        "date": date,
        "note": note,
      };
}
