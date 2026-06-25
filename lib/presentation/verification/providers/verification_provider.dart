import 'dart:io';
import 'package:flutter/material.dart';
import '../../../data/models/verification/verification_model.dart';
import '../../../domain/repositories/verification_repository.dart';

class VerificationViewModel extends ChangeNotifier {
  final VerificationRepository repository;

  VerificationViewModel({required this.repository});

  VerificationStatusModel? _status;
  bool _isLoading = false;
  String? _error;

  VerificationStatusModel? get status => _status;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchStatus() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _status = await repository.getStatus();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> uploadDocument(String type, File file) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final success = await repository.uploadDoc(type, file);
      if (success) {
        await fetchStatus(); // Refresh status after upload
        return true;
      }
      return false;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
