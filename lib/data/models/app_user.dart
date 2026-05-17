import 'dart:convert';

class AppUser {
  final String id;
  // final String email;
  final String name;
  final String phone;
  final String address;
  final String experienceYears;
  final String experienceLevel;

  const AppUser({
    required this.id,
    // required this.email,
    required this.name,
    required this.phone,
    required this.address,
    required this.experienceYears,
    required this.experienceLevel,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      // 'email': email,
      'name': name,
      'phone': phone,
      'address': address,
      'experienceYears': experienceYears,
      'experienceLevel': experienceLevel,
    };
  }

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      id: map['id'] as String,
      // email: map['email'] as String,
      name: map['name'] as String,
      phone: map['phone'] as String,
      address: map['address'] as String,
      experienceYears: map['experienceYears'] as String,
      experienceLevel: map['experienceLevel'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory AppUser.fromJson(String source) =>
      AppUser.fromMap(json.decode(source) as Map<String, dynamic>);
}
