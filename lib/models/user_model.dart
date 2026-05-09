class UserModel {
  String id;
  String name;
  String phone;
  String password;
  String avatar;
  String createdAt;

  UserModel({
    this.id = "",
    this.name = "",
    this.phone = "",
    this.password = "",
    this.avatar = "",
    this.createdAt = "",
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id']?.toString() ?? "",
      name: json['name'] ?? "",
      phone: json['phone'] ?? "",
      password: json['password'] ?? "",
      avatar: json['avatar'] ?? "",
      createdAt: json['createdAt'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "phone": phone,
      "password": password,
      "avatar": avatar,
      "createdAt": createdAt,
    };
  }
}
