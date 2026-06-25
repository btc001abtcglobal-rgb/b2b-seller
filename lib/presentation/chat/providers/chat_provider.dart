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

  Future<void> sendMessage(String conversationId, String content) async {
    // Add message locally for immediate feedback (optional, but good for UX)
    final tempMsg = Message(
      id: 'temp_${DateTime.now().millisecondsSinceEpoch}',
      senderId: 'me', // Assuming 'me' for current user
      content: content,
      sentAt: DateTime.now(),
      isMe: true,
    );
    _currentMessages.add(tempMsg);
    notifyListeners();

    try {
      final realMsg = await _chatRepository.sendMessage(
        conversationId,
        content,
      );
      // Replace temp message with real one from server
      final index = _currentMessages.indexOf(tempMsg);
      if (index != -1) {
        _currentMessages[index] = realMsg;
      }
      notifyListeners();
    } on Failure catch (e) {
      _currentMessages.remove(tempMsg);
      _setError(e.message);
    } catch (e) {
      _currentMessages.remove(tempMsg);
      _setError(e.toString());
    }
  }
}
