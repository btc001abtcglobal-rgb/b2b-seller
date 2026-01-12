import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../common/widgets/custom_text_field.dart';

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
  final _businessNameController = TextEditingController(
    text: 'ABC Industrial Solutions',
  );
  final _taglineController = TextEditingController(
    text: 'Premium Industrial Equipment Supplier',
  );
  final _yearEstablishedController = TextEditingController(text: '2012');
  final _employeeCountController = TextEditingController(text: '50-100');
  final _turnoverController = TextEditingController(text: '₹10-25 Cr');
  final _phoneController = TextEditingController(text: '+91 98765 43210');
  final _emailController = TextEditingController(
    text: 'contact@abcindustrial.com',
  );
  final _websiteController = TextEditingController(
    text: 'www.abcindustrial.com',
  );
  final _addressController = TextEditingController(
    text: 'Mumbai, Maharashtra, India',
  );

  String _businessType = 'Pvt. Ltd.';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _businessNameController.dispose();
    _taglineController.dispose();
    _yearEstablishedController.dispose();
    _employeeCountController.dispose();
    _turnoverController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _websiteController.dispose();
    _addressController.dispose();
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
      body: Form(
        key: _formKey,
        child: Column(
          children: [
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
            _buildBottomBar(),
          ],
        ),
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
            label: 'Tagline',
            hint: 'Short description of your business',
            controller: _taglineController,
            icon: Icons.text_fields,
          ),
          const SizedBox(height: 20),
          CustomTextField(
            label: 'Year Established',
            hint: 'e.g. 2012',
            controller: _yearEstablishedController,
            icon: Icons.calendar_today,
            keyboardType: TextInputType.number,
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
                onChanged: (val) => setState(() => _businessType = val!),
              ),
            ),
          ),
          const SizedBox(height: 20),
          CustomTextField(
            label: 'Employee Count',
            hint: 'e.g. 50-100',
            controller: _employeeCountController,
            icon: Icons.people,
          ),
          const SizedBox(height: 20),
          CustomTextField(
            label: 'Annual Turnover',
            hint: 'e.g. ₹10-25 Cr',
            controller: _turnoverController,
            icon: Icons.currency_rupee,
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
          onPressed: _saveProfile,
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
            'Save Changes',
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
          ),
        ),
      ),
    );
  }

  void _saveProfile() {
    if (_formKey.currentState?.validate() ?? false) {
      // Save profile logic
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile updated successfully!'),
          backgroundColor: AppColors.success,
        ),
      );
      Navigator.pop(context);
    }
  }
}
