import 'dart:convert';

class UserModel {
  final String id;
  final String name;
  final String email;
  final int age;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.age,
  });

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    int? age,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      age: age ?? this.age,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'age': age,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id']?.toString() ?? '',
      name: map['name']?.toString() ?? '',
      email: map['email']?.toString() ?? '',
      age: (map['age'] is int)
          ? map['age'] as int
          : int.tryParse(map['age']?.toString() ?? '0') ?? 0,
    );
  }

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel.fromMap(json);

  Map<String, dynamic> toJson() => toMap();

  String encodeJson() => jsonEncode(toJson());

  factory UserModel.decodeJson(String source) =>
      UserModel.fromJson(jsonDecode(source) as Map<String, dynamic>);
}