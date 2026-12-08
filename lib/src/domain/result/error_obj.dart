final class ErrorObj implements Exception {
  new({required this.message, required this.description});

  final String message;
  final String description;

  @override
  String toString() {
    return 'ErrorObj(message: $message, description: $description)';
  }
}
