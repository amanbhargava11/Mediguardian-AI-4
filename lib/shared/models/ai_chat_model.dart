class AiChatModel {
  final String id;
  final String message;
  final String role; // 'user' | 'assistant'
  final DateTime timestamp;

  AiChatModel({
    required this.id, required this.message,
    required this.role, required this.timestamp,
  });

  factory AiChatModel.fromJson(Map<String, dynamic> j) => AiChatModel(
    id: j['id'] ?? '', message: j['message'] ?? '',
    role: j['role'] ?? 'user',
    timestamp: DateTime.parse(j['timestamp']),
  );

  Map<String, dynamic> toJson() => {
    'id': id, 'message': message, 'role': role,
    'timestamp': timestamp.toIso8601String(),
  };
}
