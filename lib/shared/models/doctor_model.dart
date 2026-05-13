class DoctorModel {
  final String id;
  final String userId;
  final String specialization;
  final int? experience;
  final double? rating;

  DoctorModel({
    required this.id,
    required this.userId,
    required this.specialization,
    this.experience,
    this.rating,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> j) => DoctorModel(
    id: j['id'] ?? '',
    userId: j['userId'] ?? '',
    specialization: j['specialization'] ?? '',
    experience: j['experience'],
    rating: j['rating']?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    'id': id, 'userId': userId, 'specialization': specialization,
    'experience': experience, 'rating': rating,
  };
}
