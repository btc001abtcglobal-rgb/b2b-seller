import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../common/widgets/custom_text_field.dart';
import '../providers/business_provider.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _businessNameController = TextEditingController();
  final _taglineController = TextEditingController();
  final _industryController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _websiteController = TextEditingController();
  final _addressController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _populateFields();
    });
  }

  void _populateFields() {
    final business = context.read<BusinessViewModel>().business;
    if (business != null) {
      setState(() {
        _businessNameController.text = business.name;
        _taglineController.text = business.slug ?? '';
        _industryController.text = business.industry ?? '';
        _phoneController.text = business.phone ?? '';
        _emailController.text = business.email ?? '';
        _websiteController.text = business.website ?? '';
        _addressController.text = business.companyAddress ?? '';
        _descriptionController.text = business.businessDescription ?? '';
      });
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _businessNameController.dispose();
    _taglineController.dispose();
    _industryController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _websiteController.dispose();
    _addressController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Edit Profile',
          style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.w900),
        ),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textTertiary,
          indicatorColor: AppColors.primary,
          indicatorWeight: 3,
          labelStyle: const TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 14,
          ),
          tabs: const [
            Tab(text: 'Basic Info'),
            Tab(text: 'Business'),
            Tab(text: 'Contact'),
          ],
        ),
      ),
      body: Consumer<BusinessViewModel>(
        builder: (context, viewModel, child) {
          return Form(
            key: _formKey,
            child: Column(
              children: [
                if (viewModel.isLoading) const LinearProgressIndicator(),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildBasicInfoTab(),
                      _buildBusinessTab(),
                      _buildContactTab(),
                    ],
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

  Widget _buildBasicInfoTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextField(
            label: 'Business Name',
            hint: 'Enter business name',
            controller: _businessNameController,
            icon: Icons.business,
            isRequired: true,
            validator: (val) => val?.isEmpty ?? true ? 'Required' : null,
          ),
          const SizedBox(height: 20),
          CustomTextField(
            label: 'Tagline / Slug',
            hint: 'e.g. premier-industrial',
            controller: _taglineController,
            icon: Icons.link,
          ),
          const SizedBox(height: 20),
          CustomTextField(
            label: 'Industry',
            hint: 'e.g. Manufacturing',
            controller: _industryController,
            icon: Icons.category,
          ),
          const SizedBox(height: 20),
          CustomTextField(
            label: 'Description',
            hint: 'Tell buyers about your business',
            controller: _descriptionController,
            icon: Icons.description,
            maxLines: 5,
          ),
        ],
      ),
    );
  }

  Widget _buildBusinessTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                Icon(
                  Icons.business_center,
                  size: 64,
                  color: AppColors.primary.withValues(alpha: 0.2),
                ),
                const SizedBox(height: 16),
                Text('Additional Business Details', style: AppTextStyles.h3),
                const SizedBox(height: 8),
                Text(
                  'Working hours, certifications and other details can be updated soon.',
                  style: AppTextStyles.bodyMedium,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextField(
            label: 'Phone Number',
            hint: '+91 XXXXX XXXXX',
            controller: _phoneController,
            icon: Icons.phone,
            isRequired: true,
            keyboardType: TextInputType.phone,
            validator: (val) => val?.isEmpty ?? true ? 'Required' : null,
          ),
          const SizedBox(height: 20),
          CustomTextField(
            label: 'Email',
            hint: 'contact@example.com',
            controller: _emailController,
            icon: Icons.email,
            isRequired: true,
            keyboardType: TextInputType.emailAddress,
            validator: (val) => val?.isEmpty ?? true ? 'Required' : null,
          ),
          const SizedBox(height: 20),
          CustomTextField(
            label: 'Website',
            hint: 'www.example.com',
            controller: _websiteController,
            icon: Icons.language,
            keyboardType: TextInputType.url,
          ),
          const SizedBox(height: 20),
          CustomTextField(
            label: 'Address',
            hint: 'City, State, Country',
            controller: _addressController,
            icon: Icons.location_on,
            maxLines: 3,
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
          onPressed: viewModel.isLoading ? null : () => _saveProfile(viewModel),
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
            viewModel.isLoading ? 'Saving...' : 'Save Changes',
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
          ),
        ),
      ),
    );
  }

  Future<void> _saveProfile(BusinessViewModel viewModel) async {
    if (_formKey.currentState?.validate() ?? false) {
      final success = await viewModel.updateProfile({
        'name': _businessNameController.text,
        'slug': _taglineController.text,
        'industry': _industryController.text,
        'company_address': _addressController.text,
        'business_description': _descriptionController.text,
        'phone': _phoneController.text,
        'email': _emailController.text,
        'website': _websiteController.text,
      });

      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profile updated successfully!'),
            backgroundColor: AppColors.success,
          ),
        );
        Navigator.pop(context);
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to update profile: ${viewModel.error}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
