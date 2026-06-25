import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../routes/route_names.dart';
import '../../business_profile/providers/business_provider.dart';

class ServiceAreaScreen extends StatefulWidget {
  const ServiceAreaScreen({super.key});

  @override
  State<ServiceAreaScreen> createState() => _ServiceAreaScreenState();
}

class _ServiceAreaScreenState extends State<ServiceAreaScreen> {
  bool _serveAllIndia = false;
  final Set<String> _selectedStates = {};
  final Set<String> _selectedCities = {};

  final List<String> _states = [
    'Maharashtra',
    'Gujarat',
    'Karnataka',
    'Tamil Nadu',
    'Delhi',
    'Uttar Pradesh',
    'Rajasthan',
    'West Bengal',
    'Madhya Pradesh',
  ];

  final Map<String, List<String>> _cities = {
    'Maharashtra': ['Mumbai', 'Pune', 'Nagpur', 'Nashik'],
    'Gujarat': ['Ahmedabad', 'Surat', 'Vadodara', 'Rajkot'],
    'Karnataka': ['Bangalore', 'Mysore', 'Mangalore', 'Hubli'],
  };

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
          'Service Area',
          style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.w900),
        ),
        centerTitle: true,
      ),
      body: Consumer<BusinessViewModel>(
        builder: (context, viewModel, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (viewModel.isLoading) const LinearProgressIndicator(),
                Text(
                  'Where do you serve?',
                  style: AppTextStyles.h1.copyWith(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Select the locations where you provide services.',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textTertiary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 32),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Row(
                    children: [
                      Checkbox(
                        value: _serveAllIndia,
                        onChanged: (val) =>
                            setState(() => _serveAllIndia = val!),
                        activeColor: AppColors.primary,
                      ),
                      Expanded(
                        child: Text(
                          'I serve entire India',
                          style: AppTextStyles.bodyMedium.copyWith(
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (!_serveAllIndia) ...[
                  const SizedBox(height: 24),
                  Text(
                    'Select States',
                    style: AppTextStyles.h3.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _states
                        .map((state) => _buildStateChip(state))
                        .toList(),
                  ),
                  if (_selectedStates.isNotEmpty) ...[
                    const SizedBox(height: 24),
                    Text(
                      'Select Cities (Optional)',
                      style: AppTextStyles.h3.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ..._selectedStates.map((state) => _buildCitySection(state)),
                  ],
                ],
                if (_selectedStates.isNotEmpty || _serveAllIndia) ...[
                  const SizedBox(height: 32),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.check_circle,
                              color: AppColors.success,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Service Area Summary',
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: AppColors.success,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _serveAllIndia
                              ? 'Serving all of India'
                              : '${_selectedStates.length} states, ${_selectedCities.length} cities',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: Consumer<BusinessViewModel>(
        builder: (context, viewModel, child) => _buildBottomBar(viewModel),
      ),
    );
  }

  Widget _buildStateChip(String state) {
    final isSelected = _selectedStates.contains(state);

    return FilterChip(
      label: Text(state),
      selected: isSelected,
      onSelected: (val) {
        setState(() {
          if (val) {
            _selectedStates.add(state);
          } else {
            _selectedStates.remove(state);
            _cities[state]?.forEach(_selectedCities.remove);
          }
        });
      },
      selectedColor: AppColors.primary.withValues(alpha: 0.2),
      checkmarkColor: AppColors.primary,
      labelStyle: TextStyle(
        color: isSelected ? AppColors.primary : AppColors.textPrimary,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _buildCitySection(String state) {
    final cities = _cities[state] ?? [];
    if (cities.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Text(
          state,
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w900,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: cities.map((city) => _buildCityChip(city)).toList(),
        ),
      ],
    );
  }

  Widget _buildCityChip(String city) {
    final isSelected = _selectedCities.contains(city);

    return FilterChip(
      label: Text(city),
      selected: isSelected,
      onSelected: (val) {
        setState(() {
          if (val) {
            _selectedCities.add(city);
          } else {
            _selectedCities.remove(city);
          }
        });
      },
      selectedColor: AppColors.accent.withValues(alpha: 0.2),
      checkmarkColor: AppColors.accent,
      labelStyle: TextStyle(
        color: isSelected ? AppColors.accent : AppColors.textPrimary,
        fontWeight: FontWeight.w600,
        fontSize: 13,
      ),
    );
  }

  Widget _buildBottomBar(BusinessViewModel viewModel) {
    final canProceed = _serveAllIndia || _selectedStates.isNotEmpty;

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
          onPressed: canProceed && !viewModel.isLoading
              ? () => _submit(viewModel)
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 8,
            shadowColor: AppColors.primary.withValues(alpha: 0.3),
            disabledBackgroundColor: AppColors.textTertiary,
          ),
          child: Text(
            viewModel.isLoading ? 'Processing...' : 'Submit for Verification',
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
          ),
        ),
      ),
    );
  }

  void _submit(BusinessViewModel viewModel) async {
    final success = await viewModel.updateProfile({
      'service_all_india': _serveAllIndia,
      'service_states': _selectedStates.toList(),
      'service_cities': _selectedCities.toList(),
    });

    if (success && mounted) {
      Navigator.pushNamed(context, RouteNames.verificationStatus);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to update service area: ${viewModel.error}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
