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

  Lead? _currentLead;
  Lead? get currentLead => _currentLead;

  // Statistics
  Map<String, dynamic>? _stats;
  Map<String, dynamic>? get stats => _stats;

  // History
  List<Map<String, dynamic>> _leadHistory = [];
  List<Map<String, dynamic>> get leadHistory => _leadHistory;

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

  Future<void> fetchLeads({
    String? status,
    String? priority,
    String? search,
    bool? isBlocked,
  }) async {
    _setLoading(true);
    try {
      _leads = await _leadRepository.getLeads(
        status: status,
        priority: priority,
        search: search,
        isBlocked: isBlocked,
      );
      _setLoading(false);
    } on Failure catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<bool> createLead(Map<String, dynamic> leadData) async {
    _setLoading(true);
    try {
      await _leadRepository.createLead(leadData);
      // Refresh the list after creation
      await fetchLeads();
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

  Future<void> fetchLeadById(String id) async {
    _setLoading(true);
    try {
      _currentLead = await _leadRepository.getLeadById(id);
      _setLoading(false);
    } on Failure catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<bool> updateLeadStatus(
    String id,
    String status, {
    String? notes,
  }) async {
    _setLoading(true);
    try {
      await _leadRepository.updateLeadStatus(id, status, notes: notes);
      // Refresh list or current lead if needed
      if (_currentLead?.id == id) {
        // Optimistic update or refetch
        fetchLeadById(id);
      }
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
      // Remove from list locally if we are filtering out blocked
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

  Future<bool> unblockLead(String id) async {
    _setLoading(true);
    try {
      await _leadRepository.unblockBuyer(id);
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

  Future<bool> reportLead(String id, String reason, String category) async {
    _setLoading(true);
    try {
      await _leadRepository.reportBuyer(id, reason, category);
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

  Future<void> fetchLeadStatistics() async {
    // Don't set global loading for stats to allow dashboard to load other things
    try {
      _stats = await _leadRepository.getLeadStatistics();
      notifyListeners();
    } catch (e) {
      debugPrint('Error fetching lead stats: $e');
    }
  }

  Future<void> fetchLeadHistory(String id) async {
    try {
      _leadHistory = await _leadRepository.getLeadHistory(id);
      notifyListeners();
    } catch (e) {
      debugPrint('Error fetching lead history: $e');
    }
  }
}
