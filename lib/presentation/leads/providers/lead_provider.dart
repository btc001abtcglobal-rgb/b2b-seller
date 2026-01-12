import 'package:flutter/material.dart';
import '../../../core/errors/failure.dart';
import '../../../domain/entities/lead/lead.dart';
import '../../../domain/repositories/lead_repository.dart';

class LeadViewModel extends ChangeNotifier {
  final LeadRepository _leadRepository;

  LeadViewModel({required LeadRepository leadRepository})
    : _leadRepository = leadRepository;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  List<Lead> _leads = [];
  List<Lead> get leads => _leads;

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

  Future<void> fetchLeads({String? status, String? priority}) async {
    _setLoading(true);
    try {
      _leads = await _leadRepository.getLeads(
        status: status,
        priority: priority,
      );
      _setLoading(false);
    } on Failure catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<bool> logCall(String id, Map<String, dynamic> callData) async {
    _setLoading(true);
    try {
      await _leadRepository.logCall(id, callData);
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

  Future<bool> blockLead(String id, String reason) async {
    _setLoading(true);
    try {
      await _leadRepository.blockBuyer(id, reason);
      _leads.removeWhere((l) => l.id == id);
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
