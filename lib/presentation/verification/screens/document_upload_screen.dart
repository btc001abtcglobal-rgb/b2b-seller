import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../config/app_text_styles.dart';
import '../../../routes/route_names.dart';
import '../providers/verification_provider.dart';
import '../../../data/models/verification/verification_model.dart';

class DocumentUploadScreen extends StatefulWidget {
  const DocumentUploadScreen({super.key});

  @override
  State<DocumentUploadScreen> createState() => _DocumentUploadScreenState();
}

class _DocumentUploadScreenState extends State<DocumentUploadScreen> {
  final ImagePicker _picker = ImagePicker();
  final Map<String, File?> _selectedFiles = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<VerificationViewModel>().fetchStatus();
    });
  }

  Future<void> _pickDocument(String type) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _selectedFiles[type] = File(image.path);
      });

      if (!mounted) return;

      // Auto-upload after picking
      final success = await context
          .read<VerificationViewModel>()
          .uploadDocument(type, File(image.path));

      if (!mounted) return;

      if (success) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('$type uploaded successfully')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Business Verification',
          style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.w900),
        ),
      ),
      body: Consumer<VerificationViewModel>(
        builder: (context, verVm, child) {
          if (verVm.isLoading && verVm.status == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final status = verVm.status;
          final docs = status?.documents ?? [];

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildIntroHeader(),
                const SizedBox(height: 32),
                _buildDocItem('GST Certificate', docs, true),
                _buildDocItem('PAN Card', docs, true),
                _buildDocItem('Trade License', docs, true),
                _buildDocItem('Address Proof', docs, false),
                _buildDocItem('Bank Details', docs, false),
                const SizedBox(height: 40),
                if (verVm.error != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Text(
                      verVm.error!,
                      style: const TextStyle(color: Colors.red, fontSize: 12),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildIntroHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Upload Documents',
          style: AppTextStyles.h1.copyWith(
            fontSize: 28,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'We need these to verify your business and enable full platform features.',
          style: AppTextStyles.bodyMedium.copyWith(
            color: const Color(0xFF64748B),
          ),
        ),
      ],
    );
  }

  Widget _buildDocItem(
    String type,
    List<VerificationDocModel> uploadedDocs,
    bool isRequired,
  ) {
    final docModel = uploadedDocs.where((d) => d.type == type).firstOrNull;
    final isUploaded = docModel != null;
    final status = docModel?.status.toLowerCase() ?? 'not_started';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isUploaded
              ? const Color(0xFF007BFF).withValues(alpha: 0.2)
              : const Color(0xFFF1F5F9),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _getStatusColor(status).withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _getStatusIcon(status),
                  color: _getStatusColor(status),
                  size: 20,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      type,
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      isRequired ? 'Required' : 'Optional',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: const Color(0xFF64748B),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
              _buildAction(type, status),
            ],
          ),
          if (status == 'rejected' && docModel?.rejectionReason != null)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                'Reason: ${docModel!.rejectionReason}',
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAction(String type, String status) {
    if (status == 'verified') {
      return const Icon(Icons.verified_rounded, color: Colors.green);
    }

    return TextButton(
      onPressed: () => _pickDocument(type),
      child: Text(
        status == 'not_started' || status == 'rejected' ? 'UPLOAD' : 'CHANGE',
        style: TextStyle(
          color: const Color(0xFF007BFF),
          fontWeight: FontWeight.w900,
          fontSize: 12,
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'verified':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'rejected':
        return Colors.red;
      default:
        return Colors.blueGrey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'verified':
        return Icons.check_circle_rounded;
      case 'pending':
        return Icons.hourglass_top_rounded;
      case 'rejected':
        return Icons.error_outline_rounded;
      default:
        return Icons.upload_file_rounded;
    }
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: () => Navigator.pushNamed(context, RouteNames.serviceArea),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: const Text(
          'Continue to Service Area',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
      ),
    );
  }
}
