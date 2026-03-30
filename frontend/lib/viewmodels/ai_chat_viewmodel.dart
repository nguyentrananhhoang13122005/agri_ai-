// Copyright (c) 2025 CuongKenn and ICTU-OpenAgri Contributors
// Licensed under the MIT License. See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import '../models/chat_message.dart';
import '../services/ai_service.dart';

class AiChatViewModel extends ChangeNotifier {
  final AiService _aiService = AiService();
  final TextEditingController messageController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  final List<ChatMessage> _messages = [];
  List<ChatMessage> get messages => List.unmodifiable(_messages);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // Optional farm context passed from dashboard
  Map<String, dynamic>? farmContext;

  AiChatViewModel() {
    _messages.add(ChatMessage.assistant('WELCOME_MSG'));
  }

  void setFarmContext(Map<String, dynamic>? context) {
    farmContext = context;
  }

  Future<void> sendMessage(String languageCode) async {
    final text = messageController.text.trim();
    if (text.isEmpty || _isLoading) return;

    messageController.clear();

    // Add user message
    _messages.add(ChatMessage.user(text));
    // Add loading placeholder
    _messages.add(ChatMessage.loading());
    _isLoading = true;
    notifyListeners();
    _scrollToBottom();

    try {
      final response = await _aiService.chat(text, languageCode, context: farmContext);

      // Replace loading with actual response
      _messages.removeLast();
      _messages.add(ChatMessage.assistant(response));
    } catch (e) {
      _messages.removeLast();
      _messages.add(ChatMessage.assistant(
        '❌ Xin lỗi, tôi không thể kết nối lúc này.\n'
        '_Lỗi: ${e.toString().replaceAll("Exception: ", "")}_',
      ));
    } finally {
      _isLoading = false;
      notifyListeners();
      _scrollToBottom();
    }
  }

  void sendQuickQuestion(String question, String languageCode) {
    messageController.text = question;
    sendMessage(languageCode);
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void clearChat() {
    _messages.clear();
    _messages.add(ChatMessage.assistant('WELCOME_MSG'));
    notifyListeners();
  }

  @override
  void dispose() {
    messageController.dispose();
    scrollController.dispose();
    super.dispose();
  }
}
