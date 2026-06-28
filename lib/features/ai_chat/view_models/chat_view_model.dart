import 'package:flutter/material.dart';
import 'package:demo_caffe/features/ai_chat/models/chat_message.dart';
import 'package:demo_caffe/features/ai_chat/services/foodie_bot_service.dart';

class ChatViewModel extends ChangeNotifier {
  ChatViewModel({FoodieBotService? botService})
      : _botService = botService ?? FoodieBotService();

  final FoodieBotService _botService;
  final List<ChatMessage> _messages = [];
  final List<String> _selectedItems = [];

  bool _isTyping = false;
  bool _isDisposed = false;

  List<ChatMessage> get messages => List.unmodifiable(_messages);
  bool get isTyping => _isTyping;
  bool get shouldShowQuickActions => _messages.length <= 1;

  void addWelcomeMessage() {
    _messages.add(
      ChatMessage(
        text: "Hello! I'm your cafe assistant. How can I help you today?",
        isUser: false,
        time: DateTime.now(),
      ),
    );
    _notifySafely();
  }

  Future<void> sendMessage(String message) async {
    final userMessage = message.trim();
    if (userMessage.isEmpty) return;

    _messages.add(
      ChatMessage(text: userMessage, isUser: true, time: DateTime.now()),
    );
    _isTyping = true;
    _notifySafely();

    final botResponse = await _botService.sendMessage(
      customerName: 'Customer',
      message: userMessage,
      selectedItems: _selectedItems,
      address: '',
    );

    _isTyping = false;
    _messages.add(
      ChatMessage(
        text: botResponse.fullText,
        isUser: false,
        time: DateTime.now(),
      ),
    );
    _notifySafely();
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  void _notifySafely() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }
}
