class AppException implements Exception {
  final String message;
  final int? statusCode;
  final StackTrace? stackTrace;

  AppException({
    String? message,
    this.statusCode,
    this.stackTrace
  }) : message = message ?? "Something went wrong";
}