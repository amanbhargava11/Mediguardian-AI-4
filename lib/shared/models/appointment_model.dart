class AppointmentModel {
  final String id;
  final String patientId;
  final String doctorId;
  final DateTime dateTime;
  final String status; // scheduled | completed | cancelled

  AppointmentModel({
    required this.id, required this.patientId,
    required this.doctorId, required this.dateTime,
    this.status = 'scheduled',
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> j) => AppointmentModel(
    id: j['id'] ?? '', patientId: j['patientId'] ?? '',
    doctorId: j['doctorId'] ?? '',
    dateTime: DateTime.parse(j['dateTime']),
    status: j['status'] ?? 'scheduled',
  );

  Map<String, dynamic> toJson() => {
    'id': id, 'patientId': patientId, 'doctorId': doctorId,
    'dateTime': dateTime.toIso8601String(), 'status': status,
  };
}
