import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../routes/route_names.dart';
import '../../common/widgets/custom_text_field.dart';

class BusinessDetailsScreen extends StatefulWidget {
  const BusinessDetailsScreen({super.key});

  @override
  State<BusinessDetailsScreen> createState() => _BusinessDetailsScreenState();
}

class _BusinessDetailsScreenState extends State<BusinessDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _businessNameController = TextEditingController();
  final _registrationNumberController = TextEditingController();
  final _gstController = TextEditingController();
  final _panController = TextEditingController();
  final _addressController = TextEditingController();
  final _pincodeController = TextEditingController();

  String _businessType = 'Pvt. Ltd.';
  double _completionPercentage = 0.0;

  @override
  void dispose() {
    _businessNameController.dispose();
    _registrationNumberController.dispose();
    _gstController.dispose();
    _panController.dispose();
    _addressController.dispose();
    _pincodeController.dispose();
    super.dispose();
  }

  void _updateCompletionPercentage() {
    int filledFields = 0;
    if (_businessNameController.text.isNotEmpty) filledFields++;
    if (_registrationNumberController.text.isNotEmpty) filledFields++;
    if (_gstController.text.isNotEmpty) filledFields++;
    if (_panController.text.isNotEmpty) filledFields++;
    if (_addressController.text.isNotEmpty) filledFields++;
    if (_pincodeController.text.isNotEmpty) filledFields++;

    setState(() {
      _completionPercentage = filledFields / 6;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Business Details',
          style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.w900),
        ),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            _buildProgressIndicator(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Legal Information',
                      style: AppTextStyles.h1.copyWith(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Provide your business registration details for verification.',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textTertiary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 32),
                    CustomTextField(
                      label: 'Legal Business Name',
                      hint: 'As per registration certificate',
                      controller: _businessNameController,
                      icon: Icons.business,
                      isRequired: true,
                      validator: (val) =>
                          val?.isEmpty ?? true ? 'Required' : null,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Business Type',
                      style: AppTextStyles.label.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w900,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _businessType,
                          isExpanded: true,
                          icon: const Icon(
                            Icons.keyboard_arrow_down,
                            color: AppColors.primary,
                          ),
                          items:
                              [
                                    'Proprietorship',
                                    'Partnership',
                                    'Pvt. Ltd.',
                                    'Public Ltd.',
                                  ]
                                  .map(
                                    (type) => DropdownMenuItem(
                                      value: type,
                                      child: Text(
                                        type,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w800,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                          onChanged: (val) =>
                              setState(() => _businessType = val!),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      label: 'Registration Number',
                      hint: 'Company registration number',
                      controller: _registrationNumberController,
                      icon: Icons.numbers,
                      isRequired: true,
                      validator: (val) =>
                          val?.isEmpty ?? true ? 'Required' : null,
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      label: 'GST Number',
                      hint: '22AAAAA0000A1Z5',
                      controller: _gstController,
                      icon: Icons.receipt_long,
                      isRequired: true,
                      validator: (val) {
                        if (val?.isEmpty ?? true) return 'Required';
                        if (val!.length != 15)
                          return 'GST must be 15 characters';
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      label: 'PAN Number',
                      hint: 'AAAAA0000A',
                      controller: _panController,
                      icon: Icons.credit_card,
                      isRequired: true,
                      validator: (val) {
                        if (val?.isEmpty ?? true) return 'Required';
                        if (val!.length != 10)
                          return 'PAN must be 10 characters';
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      label: 'Registered Address',
                      hint: 'Complete business address',
                      controller: _addressController,
                      icon: Icons.location_on,
                      maxLines: 3,
                      isRequired: true,
                      validator: (val) =>
                          val?.isEmpty ?? true ? 'Required' : null,
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      label: 'Pincode',
                      hint: '400001',
                      controller: _pincodeController,
                      icon: Icons.pin_drop,
                      keyboardType: TextInputType.number,
                      isRequired: true,
                      validator: (val) {
                        if (val?.isEmpty ?? true) return 'Required';
                        if (val!.length != 6) return 'Pincode must be 6 digits';
                        return null;
                      },
                    ),
                  ],
                ),
              ),
            ),
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Completion',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                '${(_completionPercentage * 100).toInt()}%',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: _completionPercentage,
              backgroundColor: const Color(0xFFF1F5F9),
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.primary,
              ),
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: _submit,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 8,
            shadowColor: AppColors.primary.withValues(alpha: 0.3),
          ),
          child: const Text(
            'Next: Upload Documents',
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
          ),
        ),
      ),
    );
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.pushNamed(context, RouteNames.documentUpload);
    }
  }
}
