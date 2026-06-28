class BotResponse {
  final String status;
  final int sessionId;
  final String message;
  final List<String> menu;
  final String askForNext;

  BotResponse({
    required this.status,
    required this.sessionId,
    required this.message,
    required this.menu,
    required this.askForNext,
  });

  factory BotResponse.fromJson(Map<String, dynamic> json) {
    final output = json['output'] as String?;

    if (output != null) {
      return BotResponse(
        status: 'success',
        sessionId: json['session_id'] ?? json['sessionId'] ?? 0,
        message: output,
        menu: [],
        askForNext: '',
      );
    }

    return BotResponse(
      status: json['status'] ?? json['orderStatus'] ?? 'success',
      sessionId: json['session_id'] ?? json['sessionId'] ?? 0,
      message: json['message'] ?? json['response'] ?? '',
      menu: List<String>.from(json['menu'] ?? json['availableMenu'] ?? []),
      askForNext: json['ask_for_next'] ?? '',
    );
  }

  String get fullText {
    if (menu.isEmpty && askForNext.isEmpty) {
      return _formatMessage(message);
    }

    final buffer = StringBuffer();
    buffer.writeln(_formatMessage(message));
    if (menu.isNotEmpty) {
      buffer.writeln();
      for (final item in menu) {
        buffer.writeln('- $item');
      }
    }
    if (askForNext.isNotEmpty) {
      buffer.writeln();
      buffer.write(askForNext);
    }
    return buffer.toString().trim();
  }

  static String _formatMessage(String text) {
    var formatted = text;

    formatted = formatted.replaceAllMapped(
      RegExp(r'\*\*([^*]+)\*\*'),
      (match) => match.group(1) ?? '',
    );

    formatted = formatted.replaceAll(RegExp(r'^\*\s+', multiLine: true), '- ');

    formatted = formatted.replaceAllMapped(
      RegExp(r':\s*(\d+)(\s*\(|$)', multiLine: true),
      (match) => ': \$${match.group(1)}${match.group(2)}',
    );

    return formatted.trim();
  }
}
