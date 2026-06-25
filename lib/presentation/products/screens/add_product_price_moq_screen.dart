import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../routes/route_names.dart';
import '../providers/product_form_provider.dart';

class AddProductPriceMoqScreen extends StatefulWidget {
  const AddProductPriceMoqScreen({super.key});

  @override
  State<AddProductPriceMoqScreen> createState() =>
      _AddProductPriceMoqScreenState();
}

class _AddProductPriceMoqScreenState extends State<AddProductPriceMoqScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _moqController = TextEditingController();
  final TextEditingController _stockController = TextEditingController();
  final TextEditingController _lowStockController = TextEditingController();

  @override
  void dispose() {
    _priceController.dispose();
    _moqController.dispose();
    _stockController.dispose();
    _lowStockController.dispose();
    super.dispose();
  }

  void _proceedToNext() {
    if (_formKey.currentState!.validate()) {
      context.read<ProductFormProvider>().updatePricing(
        price: double.parse(_priceController.text),
        moq: int.parse(_moqController.text),
        stockQuantity: int.parse(_stockController.text),
        lowStockThreshold: _lowStockController.text.isEmpty
            ? null
            : int.parse(_lowStockController.text),
      );
      Navigator.pushNamed(context, RouteNames.addProductSpecification);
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
            Icons.arrow_back_rounded,
            color: AppColors.textPrimary,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Add Product',
          style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.w900),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildStepIndicator(3),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Pricing & Stock',
                        style: AppTextStyles.h1.copyWith(
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Set your pricing and inventory details.',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textTertiary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 32),

                      _buildNumberField(
                        'Price per Unit *',
                        'e.g. 1500',
                        _priceController,
                        Icons.currency_rupee,
                        prefix: '₹',
                        isDecimal: true,
                        required: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Price is required';
                          }
                          final price = double.tryParse(value);
                          if (price == null || price <= 0) {
                            return 'Enter a valid price greater than 0';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),

                      _buildNumberField(
                        'Minimum Order Quantity (MOQ) *',
                        'e.g. 10',
                        _moqController,
                        Icons.shopping_cart_outlined,
                        suffix: 'units',
                        required: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'MOQ is required';
                          }
                          final moq = int.tryParse(value);
                          if (moq == null || moq <= 0) {
                            return 'Enter a valid MOQ greater than 0';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),

                      _buildNumberField(
                        'Current Stock Quantity *',
                        'e.g. 500',
                        _stockController,
                        Icons.inventory_outlined,
                        suffix: 'units',
                        required: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Stock quantity is required';
                          }
                          final stock = int.tryParse(value);
                          if (stock == null || stock < 0) {
                            return 'Enter a valid stock quantity (0 or more)';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),

                      _buildNumberField(
                        'Low Stock Alert Threshold (Optional)',
                        'e.g. 50',
                        _lowStockController,
                        Icons.warning_amber_outlined,
                        suffix: 'units',
                        required: false,
                        validator: (value) {
                          if (value != null && value.isNotEmpty) {
                            final threshold = int.tryParse(value);
                            if (threshold == null || threshold < 0) {
                              return 'Enter a valid threshold (0 or more)';
                            }
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 24),

                      // Info Card
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: AppColors.primary.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.lightbulb_outline,
                              color: AppColors.primary,
                              size: 24,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Set competitive pricing and maintain adequate stock levels to attract more buyers.',
                                style: AppTextStyles.bodySmall.copyWith(
                                  color: AppColors.textSecondary,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              _buildBottomBar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepIndicator(int currentStep) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Row(
        children: List.generate(4, (index) {
          final isCompleted = index < currentStep;
          final isCurrent = index == currentStep - 1;
          return Expanded(
            child: Container(
              height: 6,
              margin: EdgeInsets.only(right: index == 3 ? 0 : 8),
              decoration: BoxDecoration(
                color: isCompleted || isCurrent
                    ? AppColors.primary
                    : const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildNumberField(
    String label,
    String hint,
    TextEditingController controller,
    IconData icon, {
    String? prefix,
    String? suffix,
    bool isDecimal = false,
    bool required = false,
    String? Function(String?)? validator,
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
          child: TextFormField(
            controller: controller,
            keyboardType: TextInputType.numberWithOptions(decimal: isDecimal),
            inputFormatters: [
              if (isDecimal)
                FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))
              else
                FilteringTextInputFormatter.digitsOnly,
            ],
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(
                color: AppColors.textTertiary,
                fontWeight: FontWeight.normal,
              ),
              prefixIcon: Icon(icon, color: AppColors.primary, size: 22),
              prefixText: prefix,
              suffixText: suffix,
              prefixStyle: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w800,
                fontSize: 15,
              ),
              suffixStyle: TextStyle(
                color: AppColors.textTertiary,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 18),
            ),
            validator: validator,
          ),
        ),
      ],
    );
  }

  Widget _buildBottomBar() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: _proceedToNext,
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
            'Next: Specifications',
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
          ),
        ),
      ),
    );
  }
}
