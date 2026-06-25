import '../entities/business_entity.dart';

abstract class BusinessRepository {
  Future<BusinessEntity> getProfile();
  Future<void> updateBasicProfile(Map<String, dynamic> data);
  Future<void> updateContactInfo(Map<String, dynamic> data);
  Future<String> uploadLogo(String filePath);
  Future<String> uploadBanner(String filePath);
}
