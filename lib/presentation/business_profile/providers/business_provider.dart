import 'package:flutter/material.dart';
import 'package:b2b_seller/domain/entities/business_entity.dart';
import '../../../domain/repositories/business_repository.dart';

class BusinessViewModel extends ChangeNotifier {
  final BusinessRepository _businessRepository;

  BusinessViewModel({required BusinessRepository businessRepository})
    : _businessRepository = businessRepository;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  BusinessEntity? _business;
  BusinessEntity? get business => _business;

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

  Future<void> fetchProfile() async {
    _setLoading(true);
    try {
      _business = await _businessRepository.getProfile();
      _setLoading(false);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<bool> updateProfile(Map<String, dynamic> data) async {
    _setLoading(true);
    try {
      await _businessRepository.updateBasicProfile(data);
      await fetchProfile(); // Refresh profile after update
      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    }
  }

  Future<bool> updateContact(Map<String, dynamic> data) async {
    _setLoading(true);
    try {
      await _businessRepository.updateContactInfo(data);
      await fetchProfile(); // Refresh profile after update
      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    }
  }

  Future<String?> uploadLogo(String path) async {
    _setLoading(true);
    try {
      final url = await _businessRepository.uploadLogo(path);
      await fetchProfile(); // Refresh to get updated URL
      _setLoading(false);
      return url;
    } catch (e) {
      _setError(e.toString());
      return null;
    }
  }

  Future<String?> uploadBanner(String path) async {
    _setLoading(true);
    try {
      final url = await _businessRepository.uploadBanner(path);
      await fetchProfile(); // Refresh to get updated URL
      _setLoading(false);
      return url;
    } catch (e) {
      _setError(e.toString());
      return null;
    }
  }
}
