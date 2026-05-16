import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:uuid/uuid.dart';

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

  /// Cleans markdown and formats prices with $ symbol
  static String _formatMessage(String text) {
    String formatted = text;

    // Remove bold markers **text** -> text
    formatted = formatted.replaceAllMapped(
      RegExp(r'\*\*([^*]+)\*\*'),
      (match) => match.group(1) ?? '',
    );

    // Convert bullet points: *   item -> • item
    formatted = formatted.replaceAll(RegExp(r'^\*\s+', multiLine: true), '• ');

    // Add $ to standalone prices (number at end of line or before parenthesis)
    // Matches patterns like ": 30" or ": 25" and converts to ": $30" or ": $25"
    formatted = formatted.replaceAllMapped(
      RegExp(r':\s*(\d+)(\s*\(|$)', multiLine: true),
      (match) => ': \$${match.group(1)}${match.group(2)}',
    );

    return formatted.trim();
  }

  factory BotResponse.fromJson(Map<String, dynamic> json) {
    // Handle multiple response formats from n8n
    // Format 1: {"output": "..."} - AI Agent response
    // Format 2: {"message": "...", "menu": [...], ...} - Custom formatted

    final output = json['output'] as String?;

    if (output != null) {
      // AI Agent format - output contains everything
      return BotResponse(
        status: 'success',
        sessionId: json['session_id'] ?? json['sessionId'] ?? 0,
        message: output,
        menu: [],
        askForNext: '',
      );
    }

    // Custom format with separate fields
    return BotResponse(
      status: json['status'] ?? json['orderStatus'] ?? 'success',
      sessionId: json['session_id'] ?? json['sessionId'] ?? 0,
      message: json['message'] ?? json['response'] ?? '',
      menu: List<String>.from(json['menu'] ?? json['availableMenu'] ?? []),
      askForNext: json['ask_for_next'] ?? '',
    );
  }

  // Combined text for display
  String get fullText {
    // If message already contains everything (from output), return it directly
    if (menu.isEmpty && askForNext.isEmpty) {
      return _formatMessage(message);
    }

    final buffer = StringBuffer();
    buffer.writeln(_formatMessage(message));
    if (menu.isNotEmpty) {
      buffer.writeln();
      for (final item in menu) {
        buffer.writeln('• $item');
      }
    }
    if (askForNext.isNotEmpty) {
      buffer.writeln();
      buffer.write(askForNext);
    }
    return buffer.toString().trim();
  }
}

class FoodieBotService {
  //for testing
  final String testWebhookUrl =
      'https://fazilqazi.app.n8n.cloud/webhook-test/foodiebot-webhook';

  final String productionWebhookUrl =
      'https://fazilqazi.app.n8n.cloud/webhook/foodiebot-webhook';
  //https://fazilqazi.app.n8n.cloud/webhook-test/foodiebot-webhook
  // final String webhookUrl =
  //     'https://fazilqazi.app.n8n.cloud/webhook/foodiebot-webhook';
  final uuid = Uuid();

  Future<BotResponse> sendMessage({
    required String customerName,
    required String message,
    required List<String> selectedItems,
    required String address,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(testWebhookUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "customer_name": customerName,
          "session_id": uuid.v4(), // Generate a new UUID for each session
          "message": message,
          "selected_items": selectedItems,
          "address": address,
        }),
      );

      if (response.statusCode == 200) {
        // Debug log

        final decoded = jsonDecode(response.body);

        // Handle if response is an array (n8n sometimes wraps in array)
        Map<String, dynamic> json;
        if (decoded is List && decoded.isNotEmpty) {
          json = decoded[0] as Map<String, dynamic>;
        } else {
          json = decoded as Map<String, dynamic>;
        }

        // Debug log
        return BotResponse.fromJson(json);
      } else {
        return BotResponse(
          status: 'error',
          sessionId: 0,
          message: 'Error: ${response.statusCode}',
          menu: [],
          askForNext: '',
        );
      }
    } catch (e) {
      // Debug log
      return BotResponse(
        status: 'error',
        message: 'Exception: $e',
        menu: [],
        askForNext: '',
        sessionId: 0,
      );
    }
  }
}
