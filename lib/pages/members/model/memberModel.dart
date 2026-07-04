class MemberModel {
  final int? id;
  final String name;
  final String userId;
  final String email;
  final String phone;
  final String password;
  final String role;
  final String photoUrl;
  final String joinDate;

  MemberModel({
    this.id,
    required this.name,
    this.userId = "",
    this.email = "",
    this.phone = "",
    this.password = "",
    this.role = "member",
    this.photoUrl = "",
    this.joinDate = "",
  });

  factory MemberModel.fromMap(Map<String, dynamic> map) => MemberModel(
        id: map["id"] as int?,
        name: (map["name"] ?? "") as String,
        userId: (map["userId"] ?? "") as String,
        email: (map["email"] ?? "") as String,
        phone: (map["phone"] ?? "") as String,
        password: (map["password"] ?? "") as String,
        role: (map["role"] ?? "member") as String,
        photoUrl: (map["photoUrl"] ?? "") as String,
        joinDate: (map["joinDate"] ?? "") as String,
      );

  Map<String, dynamic> toMap() => {
        if (id != null) "id": id,
        "name": name,
        "userId": userId,
        "email": email,
        "phone": phone,
        "password": password,
        "role": role,
        "photoUrl": photoUrl,
        "joinDate": joinDate,
      };

  bool get isAdmin => role == "admin";
}
