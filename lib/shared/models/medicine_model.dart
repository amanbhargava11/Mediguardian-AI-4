class MedicineModel {
  final String id;
  final String name;
  final String dosage;
  final String frequency;
  final DateTime? startDate;
  final DateTime? endDate;

  MedicineModel({
    required this.id, required this.name,
    required this.dosage, required this.frequency,
    this.startDate, this.endDate,
  });

  factory MedicineModel.fromJson(Map<String, dynamic> j) => MedicineModel(
    id: j['id'] ?? '', name: j['name'] ?? '',
    dosage: j['dosage'] ?? '', frequency: j['frequency'] ?? '',
  );

  Map<String, dynamic> toJson() => {
    'id': id, 'name': name, 'dosage': dosage, 'frequency': frequency,
  };
}
