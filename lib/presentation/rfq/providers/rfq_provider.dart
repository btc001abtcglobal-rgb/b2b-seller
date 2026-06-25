import 'package:flutter/material.dart';
import '../../../domain/entities/rfq/rfq.dart';
import '../../../domain/repositories/rfq_repository.dart';

class RfqViewModel extends ChangeNotifier {
  final RfqRepository _rfqRepository;

  RfqViewModel({required RfqRepository rfqRepository})
    : _rfqRepository = rfqRepository;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  List<Rfq> _rfqs = [];
  List<Rfq> get rfqs => _rfqs;

  Rfq? _selectedRfq;
  Rfq? get selectedRfq => _selectedRfq;

  Rfq? _currentRfq;
  Rfq? get currentRfq => _currentRfq;

  List<Quote> _quotes = [];
  List<Quote> get quotes => _quotes;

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

  Future<void> fetchRfqs() async {
    _setLoading(true);
    try {
      _rfqs = await _rfqRepository.getRfqs();
      _setLoading(false);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> fetchRfqById(String id) async {
    _setLoading(true);
    try {
      _currentRfq = await _rfqRepository.getRfqById(id);
      _setLoading(false);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> fetchRfqDetails(String id) async {
    _setLoading(true);
    try {
      _selectedRfq = await _rfqRepository.getRfqById(id);
      _quotes = await _rfqRepository.getQuotesForRfq(id);
      _setLoading(false);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<bool> submitQuote(String rfqId, Quote quote) async {
    _setLoading(true);
    try {
      await _rfqRepository.submitQuote(rfqId, quote);
      await fetchRfqDetails(rfqId); // Refresh details and quotes
      _setLoading(false);
      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    }
  }
}
