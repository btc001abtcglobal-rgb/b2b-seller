import 'package:flutter/material.dart';
import '../../../core/errors/failure.dart';
import '../../../domain/entities/chat/chat.dart';
import '../../../domain/repositories/chat_repository.dart';

class ChatViewModel extends ChangeNotifier {
  final ChatRepository _chatRepository;

  ChatViewModel({required ChatRepository chatRepository})
    : _chatRepository = chatRepository;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  List<Conversation> _inbox = [];
  List<Conversation> get inbox => _inbox;

  List<Message> _currentMessages = [];
  List<Message> get currentMessages => _currentMessages;

  void _setLoading(bool value) {
    _isLoading = value;
    if (value) _error = null;
    notifyListeners();
  }

  void _setError(String message) {
    _error = message;
    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchInbox() async {
    _setLoading(true);
    try {
      _inbox = await _chatRepository.getInbox();
      _setLoading(false);
    } on Failure catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> fetchMessages(String conversationId) async {
    _setLoading(true);
    try {
      _currentMessages = await _chatRepository.getMessages(conversationId);
      _setLoading(false);
    } on Failure catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<bool> addQuickReply(String shortcut, String content) async {
    _setLoading(true);
    try {
      await _chatRepository.saveQuickReply(shortcut, content);
      _setLoading(false);
      return true;
    } on Failure catch (e) {
      _setError(e.message);
      return false;
    } catch (e) {
      _setError(e.toString());
      return false;
    }
  }
}
