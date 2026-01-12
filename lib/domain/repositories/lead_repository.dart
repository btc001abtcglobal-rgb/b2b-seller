import '../entities/lead/lead.dart';

abstract class LeadRepository {
  Future<List<Lead>> getLeads({String? status, String? priority});
  Future<void> logCall(String id, Map<String, dynamic> callData);
  Future<void> blockBuyer(String id, String reason);
}
