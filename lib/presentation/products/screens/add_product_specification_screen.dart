import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../domain/entities/product/product.dart';
import '../providers/product_form_provider.dart';
import '../providers/product_provider.dart';

class AddProductSpecificationScreen extends StatefulWidget {
  const AddProductSpecificationScreen({super.key});

  @override
  State<AddProductSpecificationScreen> createState() =>
      _AddProductSpecificationScreenState();
}

class _AddProductSpecificationScreenState
    extends State<AddProductSpecificationScreen> {
  final List<Map<String, TextEditingController>> _specifications = [];
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    // Start with one empty specification field
    _addSpecification();
  }

  @override
  void dispose() {
    for (var spec in _specifications) {
      spec['key']?.dispose();
      spec['value']?.dispose();
    }
    super.dispose();
  }

  void _addSpecification() {
    setState(() {
      _specifications.add({
        'key': TextEditingController(),
        'value': TextEditingController(),
      });
    });
  }

  void _removeSpecification(int index) {
    setState(() {
      _specifications[index]['key']?.dispose();
      _specifications[index]['value']?.dispose();
      _specifications.removeAt(index);
    });
  }

  Future<void> _submitProduct() async {
    setState(() {
      _isSubmitting = true;
    });

    try {
      final formProvider = context.read<ProductFormProvider>();
      final productVm = context.read<ProductViewModel>();

      // Collect specifications
      final Map<String, dynamic> specs = {};
      for (var spec in _specifications) {
        final key = spec['key']?.text.trim() ?? '';
        final value = spec['value']?.text.trim() ?? '';
        if (key.isNotEmpty && value.isNotEmpty) {
          specs[key] = value;
        }
      }

      formProvider.updateSpecifications(specs);

      // Create product from form data
      final formData = formProvider.formData;

      if (!formData.isComplete) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Please complete all required fields'),
              backgroundColor: Colors.red,
            ),
          );
        }
        setState(() {
          _isSubmitting = false;
        });
        return;
      }

      final product = Product(
        name: formData.name!,
        description: formData.description,
        category: formData.category,
        sku: formData.sku,
        price: formData.price!,
        moq: formData.moq!,
        stockQuantity: formData.stockQuantity!,
        specifications: specs.isNotEmpty ? specs : null,
        images: formData.imageUrls.isNotEmpty ? formData.imageUrls : null,
        status: 'active',
      );

      // Submit to API
      final success = await productVm.addProduct(product);

      if (mounted) {
        if (success) {
          // Clear form data
          formProvider.clearForm();

          // Show success message
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Product added successfully!'),
              backgroundColor: Colors.green,
            ),
          );

          // Navigate back to product list
          Navigator.of(context).popUntil((route) => route.isFirst);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(productVm.error ?? 'Failed to add product'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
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
        child: Column(
          children: [
            _buildStepIndicator(4),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Specifications',
                      style: AppTextStyles.h1.copyWith(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Add technical details and specifications (optional).',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textTertiary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Specifications List
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _specifications.length,
                      itemBuilder: (context, index) {
                        return _buildSpecificationField(index);
                      },
                    ),

                    const SizedBox(height: 16),

                    // Add More Button
                    OutlinedButton.icon(
                      onPressed: _addSpecification,
                      icon: const Icon(Icons.add_circle_outline),
                      label: const Text('Add More Specification'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primary,
                        side: BorderSide(color: AppColors.primary, width: 2),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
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
                            Icons.info_outline,
                            color: AppColors.primary,
                            size: 24,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Examples: Material: Steel, Weight: 50kg, Dimensions: 100x50x30cm',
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

  Widget _buildSpecificationField(int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _specifications[index]['key'],
                  decoration: const InputDecoration(
                    hintText: 'Property (e.g. Material)',
                    hintStyle: TextStyle(
                      color: AppColors.textTertiary,
                      fontSize: 14,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
              ),
              if (_specifications.length > 1)
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  onPressed: () => _removeSpecification(index),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
            ],
          ),
          const Divider(height: 16),
          TextField(
            controller: _specifications[index]['value'],
            decoration: const InputDecoration(
              hintText: 'Value (e.g. Stainless Steel)',
              hintStyle: TextStyle(color: AppColors.textTertiary, fontSize: 14),
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          // Skip button
          Expanded(
            child: OutlinedButton(
              onPressed: _isSubmitting
                  ? null
                  : () {
                      context.read<ProductFormProvider>().updateSpecifications(
                        {},
                      );
                      _submitProduct();
                    },
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                side: BorderSide(color: AppColors.primary, width: 2),
              ),
              child: Text(
                'Skip',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Submit button
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: _isSubmitting ? null : _submitProduct,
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
              child: _isSubmitting
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : const Text(
                      'Create Product',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
