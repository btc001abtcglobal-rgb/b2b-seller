import '../entities/lead/lead.dart';

abstract class LeadRepository {
  Future<List<Lead>> getLeads({
    String? status,
    String? priority,
    String? search,
    bool? isBlocked,
  });
  Future<void> createLead(Map<String, dynamic> leadData);
  Future<Lead> getLeadById(String id);
  Future<void> logCall(String id, Map<String, dynamic> callData);
  Future<void> updateLeadStatus(String id, String status, {String? notes});
  Future<void> blockBuyer(String id, String reason);
  Future<void> unblockBuyer(String id);
  Future<void> reportBuyer(String id, String reason, String category);
  Future<Map<String, dynamic>> getLeadStatistics();
  Future<List<Map<String, dynamic>>> getLeadHistory(String id);
}
