class UserModel {
  String? id;
  String? name;
  String? phone;
  String? password;
  String? avatar;

  UserModel({
    this.id,
    this.name,
    this.phone,
    this.password,
    this.avatar,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      phone: json['phone'],
      password: json['password'],
      avatar: json['avatar'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "phone": phone,
      "password": password,
      "avatar": avatar,
    };
  }
}