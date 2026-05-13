class ApiResponse<T> {
  final T? data;
  final String? error;
  final bool success;

  ApiResponse({this.data, this.error, required this.success});

  factory ApiResponse.ok(T data)    => ApiResponse(data: data, success: true);
  factory ApiResponse.err(String e) => ApiResponse(error: e, success: false);
}
