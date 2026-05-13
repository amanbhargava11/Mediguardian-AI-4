class UserModel {
  final String id;
  final String name;
  final String email;
  final String? photoUrl;
  final String role; // 'patient' | 'doctor'

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.photoUrl,
    this.role = 'patient',
  });

  factory UserModel.fromJson(Map<String, dynamic> j) => UserModel(
    id: j['id'] ?? '',
    name: j['name'] ?? '',
    email: j['email'] ?? '',
    photoUrl: j['photoUrl'],
    role: j['role'] ?? 'patient',
  );

  Map<String, dynamic> toJson() => {
    'id': id, 'name': name, 'email': email,
    'photoUrl': photoUrl, 'role': role,
  };
}
