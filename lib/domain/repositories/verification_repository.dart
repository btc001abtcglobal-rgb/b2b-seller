import 'dart:io';
import '../../data/models/verification/verification_model.dart';

abstract class VerificationRepository {
  Future<VerificationStatusModel> getStatus();
  Future<bool> uploadDoc(String type, File file);
}
