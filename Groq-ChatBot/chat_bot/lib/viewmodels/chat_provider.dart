import 'package:chat_bot/models/chat_message.dart';
import 'package:chat_bot/services/groq_service.dart';
import 'package:flutter/material.dart';

class ChatProvider extends ChangeNotifier {
  //grqo api service
  final _apiService = GroqService(apiKey: "");

  //messages and loading
  final List<ChatMessage> _messages = [];
  bool _isLoading = false;

  //getters
  List<ChatMessage> get messages => _messages;
  bool get isLoading => _isLoading;

  //send a message
  Future<void> sendMessage(String content) async {
    //prevent empt sends
    if (content.trim().isEmpty) return;

    //user message
    final userMessage = ChatMessage(
      text: content,
      isUser: true,
      timestamp: DateTime.now(),
    );

    //add user message to chat
    _messages.add(userMessage);

    //update the UI
    notifyListeners();

    //start the loading
    _isLoading = true;

    //update the UI
    notifyListeners();

    //send message and recieve response
    try {
      final response = await _apiService.sendMessage(content);

      //response message from AI
      final responseMessage = ChatMessage(
        text: response,
        isUser: false,
        timestamp: DateTime.now(),
      );

      //add reply to chat
      _messages.add(responseMessage);
    } catch (e) {
      //error message
      final errorMessage = ChatMessage(
        text: "Sorry I encounterd an issue $e",
        isUser: false,
        timestamp: DateTime.now(),
      );

      //add to chat
      _messages.add(errorMessage);
    }

    //finished loading
    _isLoading = false;

    //update the UI
    notifyListeners();
  }
}
