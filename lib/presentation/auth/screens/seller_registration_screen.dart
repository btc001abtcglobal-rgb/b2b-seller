import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../../../data/models/auth/auth_request_models.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../routes/route_names.dart';

class SellerRegistrationScreen extends StatefulWidget {
  const SellerRegistrationScreen({super.key});

  @override
  State<SellerRegistrationScreen> createState() =>
      _SellerRegistrationScreenState();
}

class _SellerRegistrationScreenState extends State<SellerRegistrationScreen> {
  int _currentStep = 0;
  final int _totalSteps = 4;

  // Controllers - Step 1: Security
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  // Controllers - Step 2: Identity
  final TextEditingController _businessNameController = TextEditingController();
  String _selectedBusinessType = 'Manufacturer';
  final TextEditingController _gstController = TextEditingController();
  final TextEditingController _panController = TextEditingController();

  // Controllers - Step 3: Location
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _pincodeController = TextEditingController();
  final TextEditingController _countryController = TextEditingController(
    text: 'India',
  );

  // Controllers - Step 4: Specialization
  String _primaryCategory = 'Industrial Machinery';
  final List<String> _secondaryCategories = [];
  final TextEditingController _secondaryCategoryController =
      TextEditingController();

  final List<String> _businessTypes = [
    'Manufacturer',
    'Wholesaler',
    'Retailer',
    'Exporter',
  ];
  final List<String> _primaryCategories = [
    'Industrial Machinery',
    'Electronics',
    'Chemicals',
    'Textiles',
  ];

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _otpController.dispose();
    _businessNameController.dispose();
    _gstController.dispose();
    _panController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _pincodeController.dispose();
    _countryController.dispose();
    _secondaryCategoryController.dispose();
    super.dispose();
  }

  void _nextStep() async {
    if (_currentStep < _totalSteps - 1) {
      if (_currentStep == 0) {
        final password = _passwordController.text;
        bool hasUppercase = password.contains(RegExp(r'[A-Z]'));
        bool hasDigit = password.contains(RegExp(r'[0-9]'));

        if (_emailController.text.isEmpty ||
            password.isEmpty ||
            _otpController.text.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Please fill all fields and OTP')),
          );
          return;
        }

        if (password.length < 8) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Password must be at least 8 characters long'),
              backgroundColor: AppColors.error,
            ),
          );
          return;
        }

        if (!hasUppercase) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Password must contain at least one uppercase letter',
              ),
              backgroundColor: AppColors.error,
            ),
          );
          return;
        }

        if (!hasDigit) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Password must contain at least one number'),
              backgroundColor: AppColors.error,
            ),
          );
          return;
        }

        if (password != _confirmPasswordController.text) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Passwords do not match'),
              backgroundColor: AppColors.error,
            ),
          );
          return;
        }
      }
      setState(() => _currentStep++);
    } else {
      // Final Submit
      final messenger = ScaffoldMessenger.of(context);
      final navigator = Navigator.of(context);
      final authViewModel = context.read<AuthViewModel>();

      final registerRequest = RegisterRequest(
        email: _emailController.text,
        password: _passwordController.text,
        otp: _otpController.text,
        businessName: _businessNameController.text.isNotEmpty
            ? _businessNameController.text
            : 'My Business',
        businessType: _selectedBusinessType,
        location: LocationRequest(
          country: _countryController.text.isNotEmpty
              ? _countryController.text
              : 'India',
          state: _stateController.text.isNotEmpty
              ? _stateController.text
              : 'State',
          city: _cityController.text.isNotEmpty ? _cityController.text : 'City',
          pincode: _pincodeController.text.isNotEmpty
              ? _pincodeController.text
              : '000000',
          address: _addressController.text.trim().length >= 5
              ? _addressController.text.trim()
              : 'Not Provided',
        ),
        categories: CategoriesRequest(
          primary: _primaryCategory,
          secondary: _secondaryCategories,
        ),
      );

      final success = await authViewModel.register(registerRequest);

      if (success) {
        messenger.showSnackBar(
          const SnackBar(
            content: Text('Registration Successful!'),
            backgroundColor: AppColors.success,
          ),
        );
        navigator.pushNamedAndRemoveUntil(
          RouteNames.dashboard,
          (route) => false,
        );
      } else {
        messenger.showSnackBar(
          SnackBar(
            content: Text(authViewModel.error ?? 'Registration Failed'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.textPrimary,
            size: 20,
          ),
          onPressed: _prevStep,
        ),
        title: Text(
          'Step ${_currentStep + 1} of $_totalSteps',
          style: AppTextStyles.label.copyWith(
            color: AppColors.textTertiary,
            fontWeight: FontWeight.w700,
            fontSize: 14,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Progress Indicator
            _buildProgressBar(),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(24),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: _buildStepContent(),
                ),
              ),
            ),
            // Bottom Action Button
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Stack(
        children: [
          Container(
            height: 6,
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: 6,
            width:
                MediaQuery.of(context).size.width *
                ((_currentStep + 1) / _totalSteps),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: _nextStep,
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
          child: Consumer<AuthViewModel>(
            builder: (context, vm, child) {
              if (vm.isLoading && _currentStep == _totalSteps - 1) {
                return const SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                );
              }
              return Text(
                _currentStep == _totalSteps - 1 ? 'Complete Setup' : 'Continue',
                style: AppTextStyles.label.copyWith(
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                  color: Colors.white,
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildAccountSecurity();
      case 1:
        return _buildBusinessIdentity();
      case 2:
        return _buildLocationDetails();
      case 3:
        return _buildSpecialization();
      default:
        return const SizedBox.shrink();
    }
  }

  // STEP 1: ACCOUNT SECURITY
  Widget _buildAccountSecurity() {
    return Column(
      key: const ValueKey(0),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader('Security Settings', 'Protect your seller account.'),
        const SizedBox(height: 32),
        _buildTextField(
          'Email Address',
          'e.g. contact@business.com',
          _emailController,
          Icons.email_outlined,
        ),
        const SizedBox(height: 20),
        _buildOTPField(),
        const SizedBox(height: 20),
        _buildPasswordField(),
        const SizedBox(height: 24),
        _buildConfirmPasswordField(),
      ],
    );
  }

  Widget _buildOTPField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Verification Code',
              style: AppTextStyles.label.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w900,
                fontSize: 13,
              ),
            ),
            Consumer<AuthViewModel>(
              builder: (context, vm, child) {
                return TextButton(
                  onPressed: () async {
                    if (_emailController.text.isNotEmpty) {
                      final messenger = ScaffoldMessenger.of(context);
                      final success = await vm.requestOtp(
                        _emailController.text,
                      );

                      if (success) {
                        messenger.showSnackBar(
                          const SnackBar(
                            content: Text('OTP Sent Successfully'),
                            backgroundColor: AppColors.success,
                          ),
                        );
                      }
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please enter email first'),
                        ),
                      );
                    }
                  },
                  child: Text(
                    vm.isLoading ? 'Sending...' : 'Get Code',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
        const SizedBox(height: 4),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: TextField(
            controller: _otpController,
            keyboardType: TextInputType.number,
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
            decoration: const InputDecoration(
              hintText: 'Enter 6-digit OTP',
              hintStyle: TextStyle(
                color: AppColors.textTertiary,
                fontWeight: FontWeight.normal,
              ),
              prefixIcon: Icon(
                Icons.mark_email_read_outlined,
                color: AppColors.primary,
                size: 22,
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 18),
            ),
          ),
        ),
      ],
    );
  }

  // STEP 2: BUSINESS IDENTITY
  Widget _buildBusinessIdentity() {
    return Column(
      key: const ValueKey(1),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader('Business Identity', 'Legal and trade details.'),
        const SizedBox(height: 32),
        _buildTextField(
          'Business Name',
          'Sri Machinery Traders',
          _businessNameController,
          Icons.business_center_outlined,
        ),
        const SizedBox(height: 20),
        _buildDropdownField(
          'Business Type',
          _selectedBusinessType,
          _businessTypes,
          (val) => setState(() => _selectedBusinessType = val!),
        ),
        const SizedBox(height: 20),
        _buildTextField(
          'GST Number',
          '33ABCDE1234F1Z5',
          _gstController,
          Icons.assignment_outlined,
        ),
        const SizedBox(height: 20),
        _buildTextField(
          'PAN Card',
          'ABCDE1234F',
          _panController,
          Icons.badge_outlined,
        ),
      ],
    );
  }

  // STEP 3: LOCATION
  Widget _buildLocationDetails() {
    return Column(
      key: const ValueKey(2),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader('Location Hub', 'Where can buyers find you?'),
        const SizedBox(height: 32),
        _buildTextField(
          'Country',
          'India',
          _countryController,
          Icons.public_rounded,
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: _buildTextField(
                'State',
                'Tamil Nadu',
                _stateController,
                Icons.map_outlined,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildTextField(
                'City',
                'Chennai',
                _cityController,
                Icons.location_city_outlined,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        _buildTextField(
          'Pincode',
          '600001',
          _pincodeController,
          Icons.pin_drop_outlined,
          isNumeric: true,
        ),
        const SizedBox(height: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField(
              'Address (Optional)',
              'Enter full address or leave blank',
              _addressController,
              Icons.home_work_outlined,
            ),
            const SizedBox(height: 4),
            Text(
              'If provided, address must be at least 5 characters',
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textTertiary,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // STEP 4: SPECIALIZATION
  Widget _buildSpecialization() {
    return Column(
      key: const ValueKey(3),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader('Business Niche', 'Categories your business handles.'),
        const SizedBox(height: 32),
        _buildDropdownField(
          'Primary Category',
          _primaryCategory,
          _primaryCategories,
          (val) => setState(() => _primaryCategory = val!),
        ),
        const SizedBox(height: 24),
        Text(
          'Secondary Categories',
          style: AppTextStyles.label.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 12),
        _buildSecondaryCategoryInput(),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _secondaryCategories
              .map(
                (cat) => Chip(
                  label: Text(
                    cat,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                  deleteIcon: const Icon(Icons.close_rounded, size: 16),
                  onDeleted: () =>
                      setState(() => _secondaryCategories.remove(cat)),
                  backgroundColor: AppColors.iconBgLeads,
                  side: BorderSide.none,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  // REUSABLE COMPONENTS
  Widget _buildHeader(String title, String sub) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.h1.copyWith(
            fontSize: 28,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          sub,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textTertiary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(
    String label,
    String hint,
    TextEditingController controller,
    IconData icon, {
    bool isNumeric = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.label.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w900,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: TextField(
            controller: controller,
            keyboardType: isNumeric ? TextInputType.number : TextInputType.text,
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(
                color: AppColors.textTertiary,
                fontWeight: FontWeight.normal,
              ),
              prefixIcon: Icon(icon, color: AppColors.primary, size: 22),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 18),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField() {
    final password = _passwordController.text;
    final hasLength = password.length >= 8;
    final hasUppercase = password.contains(RegExp(r'[A-Z]'));
    final hasDigit = password.contains(RegExp(r'[0-9]'));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Password',
          style: AppTextStyles.label.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w900,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: TextField(
            controller: _passwordController,
            obscureText: _obscurePassword,
            onChanged: (val) => setState(() {}),
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
            decoration: InputDecoration(
              hintText: 'Create a strong password',
              hintStyle: const TextStyle(
                color: AppColors.textTertiary,
                fontWeight: FontWeight.normal,
              ),
              prefixIcon: const Icon(
                Icons.lock_outline_rounded,
                color: AppColors.primary,
                size: 22,
              ),
              suffixIcon: IconButton(
                onPressed: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
                icon: Icon(
                  _obscurePassword
                      ? Icons.visibility_off_rounded
                      : Icons.visibility_rounded,
                  color: AppColors.textTertiary,
                  size: 20,
                ),
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 18,
                horizontal: 0,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _buildRequirementChip('8+ Characters', hasLength),
            _buildRequirementChip('Uppercase', hasUppercase),
            _buildRequirementChip('Number', hasDigit),
          ],
        ),
      ],
    );
  }

  Widget _buildRequirementChip(
    String label,
    bool isMet, {
    bool isError = false,
  }) {
    Color color;
    if (isMet) {
      color = AppColors.success;
    } else if (isError) {
      color = AppColors.error;
    } else {
      color = AppColors.textTertiary;
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isMet || isError ? color : const Color(0xFFE2E8F0),
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isMet
                ? Icons.check_circle_rounded
                : (isError
                      ? Icons.error_outline_rounded
                      : Icons.radio_button_off_rounded),
            size: 14,
            color: color,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmPasswordField() {
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;
    final isMatch =
        password.isNotEmpty &&
        confirmPassword.isNotEmpty &&
        password == confirmPassword;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Confirm Password',
          style: AppTextStyles.label.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w900,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: TextField(
            controller: _confirmPasswordController,
            obscureText: _obscureConfirmPassword,
            onChanged: (val) => setState(() {}),
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
            decoration: InputDecoration(
              hintText: 'Retype your password',
              hintStyle: const TextStyle(
                color: AppColors.textTertiary,
                fontWeight: FontWeight.normal,
              ),
              prefixIcon: const Icon(
                Icons.lock_reset_rounded,
                color: AppColors.primary,
                size: 22,
              ),
              suffixIcon: IconButton(
                onPressed: () => setState(
                  () => _obscureConfirmPassword = !_obscureConfirmPassword,
                ),
                icon: Icon(
                  _obscureConfirmPassword
                      ? Icons.visibility_off_rounded
                      : Icons.visibility_rounded,
                  color: AppColors.textTertiary,
                  size: 20,
                ),
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 18,
                horizontal: 0,
              ),
            ),
          ),
        ),
        if (confirmPassword.isNotEmpty) ...[
          const SizedBox(height: 12),
          _buildRequirementChip(
            isMatch ? 'Passwords Match' : 'Passwords do not match',
            isMatch,
            isError: !isMatch,
          ),
        ],
      ],
    );
  }

  Widget _buildDropdownField(
    String label,
    String value,
    List<String> items,
    ValueChanged<String?> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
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
              value: value,
              isExpanded: true,
              icon: const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: AppColors.primary,
              ),
              items: items
                  .map(
                    (t) => DropdownMenuItem(
                      value: t,
                      child: Text(
                        t,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSecondaryCategoryInput() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: TextField(
        controller: _secondaryCategoryController,
        onSubmitted: (val) {
          if (val.isNotEmpty) {
            setState(() {
              _secondaryCategories.add(val);
              _secondaryCategoryController.clear();
            });
          }
        },
        decoration: InputDecoration(
          hintText: 'Add e.g. "Lathe Machine"',
          hintStyle: const TextStyle(
            color: AppColors.textTertiary,
            fontWeight: FontWeight.normal,
          ),
          prefixIcon: const Icon(
            Icons.category_rounded,
            color: AppColors.primary,
            size: 22,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 18),
        ),
      ),
    );
  }
}
