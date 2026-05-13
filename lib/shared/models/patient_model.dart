class PatientModel {
  final String id;
  final String userId;
  final int? age;
  final String? gender;
  final double? weight;
  final double? height;
  final List<String> conditions;

  PatientModel({
    required this.id,
    required this.userId,
    this.age, this.gender, this.weight, this.height,
    this.conditions = const [],
  });

  factory PatientModel.fromJson(Map<String, dynamic> j) => PatientModel(
    id: j['id'] ?? '',
    userId: j['userId'] ?? '',
    age: j['age'],
    gender: j['gender'],
    weight: j['weight']?.toDouble(),
    height: j['height']?.toDouble(),
    conditions: List<String>.from(j['conditions'] ?? []),
  );

  Map<String, dynamic> toJson() => {
    'id': id, 'userId': userId, 'age': age, 'gender': gender,
    'weight': weight, 'height': height, 'conditions': conditions,
  };
}
