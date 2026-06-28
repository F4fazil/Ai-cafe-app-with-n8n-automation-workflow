import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:uuid/uuid.dart';
import 'package:demo_caffe/features/ai_chat/models/bot_response.dart';

class FoodieBotService {
  static const String _testWebhookUrl =
      'https://fazilqazi.app.n8n.cloud/webhook-test/foodiebot-webhook';

  static const String productionWebhookUrl =
      'https://fazilqazi.app.n8n.cloud/webhook/foodiebot-webhook';

  final Uuid _uuid;

  FoodieBotService({Uuid? uuid}) : _uuid = uuid ?? const Uuid();

  Future<BotResponse> sendMessage({
    required String customerName,
    required String message,
    required List<String> selectedItems,
    required String address,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(_testWebhookUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'customer_name': customerName,
          'session_id': _uuid.v4(),
          'message': message,
          'selected_items': selectedItems,
          'address': address,
        }),
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        Map<String, dynamic> json;
        if (decoded is List && decoded.isNotEmpty) {
          json = decoded[0] as Map<String, dynamic>;
        } else {
          json = decoded as Map<String, dynamic>;
        }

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
