import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../providers/product_provider.dart';

/// Screen showing catalog health dashboard with issues and quick fixes
class CatalogHealthScreen extends StatefulWidget {
  const CatalogHealthScreen({super.key});

  @override
  State<CatalogHealthScreen> createState() => _CatalogHealthScreenState();
}

class _CatalogHealthScreenState extends State<CatalogHealthScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductViewModel>().fetchProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Catalog Health',
          style: AppTextStyles.h2.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
      body: Consumer<ProductViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading && viewModel.products.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          final products = viewModel.products;
          final missingImages = products
              .where((p) => p.images == null || p.images!.isEmpty)
              .length;
          final pricingIssues = products.where((p) => p.price == 0).length;
          final outOfStock = products.where((p) => p.stockQuantity == 0).length;
          final incompleteData = products
              .where((p) => p.description == null || p.description!.length < 20)
              .length;

          // Simple health score calculation
          double healthScore = 1.0;
          if (products.isNotEmpty) {
            final totalIssues =
                missingImages + pricingIssues + outOfStock + incompleteData;
            final maxPossibleIssues = products.length * 4;
            healthScore = (1 - (totalIssues / maxPossibleIssues)).clamp(
              0.0,
              1.0,
            );
          }

          return RefreshIndicator(
            onRefresh: () => viewModel.fetchProducts(),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  // Health Score Header
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(24),
                        bottomRight: Radius.circular(24),
                      ),
                    ),
                    child: Column(
                      children: [
                        SizedBox(
                          width: 140,
                          height: 140,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                width: 140,
                                height: 140,
                                child: CircularProgressIndicator(
                                  value: healthScore,
                                  strokeWidth: 12,
                                  backgroundColor: Colors.white.withValues(
                                    alpha: 0.3,
                                  ),
                                  valueColor:
                                      const AlwaysStoppedAnimation<Color>(
                                        Colors.white,
                                      ),
                                ),
                              ),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '${(healthScore * 100).toInt()}%',
                                    style: const TextStyle(
                                      fontSize: 44,
                                      fontWeight: FontWeight.w900,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Text(
                                    'Health Score',
                                    style: AppTextStyles.bodySmall.copyWith(
                                      color: Colors.white.withValues(
                                        alpha: 0.9,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: healthScore > 0.8
                                ? AppColors.success
                                : healthScore > 0.5
                                ? AppColors.warning
                                : AppColors.error,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            healthScore > 0.8
                                ? 'Good Health'
                                : healthScore > 0.5
                                ? 'Needs Improvement'
                                : 'Poor Health',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Issues Breakdown
                        Text(
                          'Issues Breakdown',
                          style: AppTextStyles.h3.copyWith(
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildIssueCard(
                          'Missing Images',
                          missingImages,
                          'Products without images',
                          Icons.image_not_supported_outlined,
                          AppColors.error,
                        ),
                        _buildIssueCard(
                          'Incomplete Data',
                          incompleteData,
                          'Missing or short descriptions',
                          Icons.error_outline_rounded,
                          AppColors.warning,
                        ),
                        _buildIssueCard(
                          'Out of Stock',
                          outOfStock,
                          'Products marked unavailable',
                          Icons.inventory_outlined,
                          AppColors.warning,
                        ),
                        _buildIssueCard(
                          'Pricing Issues',
                          pricingIssues,
                          'Invalid or missing prices',
                          Icons.currency_rupee_rounded,
                          AppColors.error,
                        ),
                        const SizedBox(height: 24),

                        // Quick Fix Actions
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: AppColors.welcomeGradient,
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.auto_fix_high_rounded,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Quick Fix Actions',
                                    style: AppTextStyles.h3.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              if (missingImages > 0)
                                _buildQuickAction(
                                  'Add missing images to $missingImages products',
                                ),
                              if (incompleteData > 0)
                                _buildQuickAction(
                                  'Complete descriptions for $incompleteData products',
                                ),
                              if (outOfStock > 0)
                                _buildQuickAction(
                                  'Update stock for $outOfStock products',
                                ),
                              if (pricingIssues > 0)
                                _buildQuickAction(
                                  'Fix pricing for $pricingIssues products',
                                ),

                              if (missingImages +
                                      incompleteData +
                                      outOfStock +
                                      pricingIssues ==
                                  0)
                                _buildQuickAction(
                                  'All products are healthy! Keep it up.',
                                ),

                              const SizedBox(height: 16),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () {
                                    // Navigate to stock management or similar
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    foregroundColor: AppColors.primary,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 14,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: Text(
                                    'Start Fixing Issues',
                                    style: AppTextStyles.label.copyWith(
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildIssueCard(
    String title,
    int count,
    String subtitle,
    IconData icon,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppColors.softShadow,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '$count',
              style: AppTextStyles.h3.copyWith(
                color: color,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAction(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle_outline_rounded,
            color: Colors.white,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.bodySmall.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
