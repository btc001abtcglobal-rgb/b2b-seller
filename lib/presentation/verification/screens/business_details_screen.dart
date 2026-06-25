import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../routes/route_names.dart';
import '../../common/widgets/custom_text_field.dart';
import '../../business_profile/providers/business_provider.dart';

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

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final business = context.read<BusinessViewModel>().business;
      if (business != null) {
        setState(() {
          _businessNameController.text = business.name;
          _gstController.text = business.taxId ?? '';
          _addressController.text = business.companyAddress ?? '';
          // Other fields might need adjustment based on where they are stored in the entity
        });
      }
    });
  }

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

  double get _completionPercentage {
    int totalFields = 6;
    int filledFields = 0;
    if (_businessNameController.text.isNotEmpty) filledFields++;
    if (_registrationNumberController.text.isNotEmpty) filledFields++;
    if (_gstController.text.isNotEmpty) filledFields++;
    if (_panController.text.isNotEmpty) filledFields++;
    if (_addressController.text.isNotEmpty) filledFields++;
    if (_pincodeController.text.isNotEmpty) filledFields++;
    return filledFields / totalFields;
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
      body: Consumer<BusinessViewModel>(
        builder: (context, viewModel, child) {
          return Form(
            key: _formKey,
            child: Column(
              children: [
                if (viewModel.isLoading) const LinearProgressIndicator(),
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
                          onChanged: (_) => setState(() {}),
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
                              onChanged: (val) {
                                if (val != null) {
                                  setState(() => _businessType = val);
                                }
                              },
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
                          onChanged: (_) => setState(() {}),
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
                          onChanged: (_) => setState(() {}),
                          validator: (val) {
                            if (val?.isEmpty ?? true) return 'Required';
                            if (val!.length != 15) {
                              return 'GST must be 15 characters';
                            }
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
                          onChanged: (_) => setState(() {}),
                          validator: (val) {
                            if (val?.isEmpty ?? true) return 'Required';
                            if (val!.length != 10) {
                              return 'PAN must be 10 characters';
                            }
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
                          onChanged: (_) => setState(() {}),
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
                          onChanged: (_) => setState(() {}),
                          validator: (val) {
                            if (val?.isEmpty ?? true) return 'Required';
                            if (val!.length != 6) {
                              return 'Pincode must be 6 digits';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
                _buildBottomBar(viewModel),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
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

  Widget _buildBottomBar(BusinessViewModel viewModel) {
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
          onPressed: viewModel.isLoading ? null : () => _submit(viewModel),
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
          child: Text(
            viewModel.isLoading ? 'Processing...' : 'Next: Upload Documents',
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
          ),
        ),
      ),
    );
  }

  void _submit(BusinessViewModel viewModel) async {
    if (_formKey.currentState?.validate() ?? false) {
      final success = await viewModel.updateProfile({
        'name': _businessNameController.text,
        'tax_id': _gstController.text,
        'company_address': _addressController.text,
        // Add more fields if backend supports them via dynamic map
      });

      if (success && mounted) {
        Navigator.pushNamed(context, RouteNames.documentUpload);
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to update details: ${viewModel.error}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
