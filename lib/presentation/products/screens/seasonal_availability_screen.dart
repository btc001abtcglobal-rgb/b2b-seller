import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';

/// Screen for managing seasonal availability of products
class SeasonalAvailabilityScreen extends StatefulWidget {
  const SeasonalAvailabilityScreen({super.key});

  @override
  State<SeasonalAvailabilityScreen> createState() =>
      _SeasonalAvailabilityScreenState();
}

class _SeasonalAvailabilityScreenState
    extends State<SeasonalAvailabilityScreen> {
  final List<SeasonalProduct> _products = [
    SeasonalProduct(
      id: '1',
      name: 'Construction Equipment',
      isSeasonallyAvailable: true,
      availableMonths: [3, 4, 5, 6, 7, 8, 9, 10],
    ),
    SeasonalProduct(
      id: '2',
      name: 'Winter Grade Machinery Oil',
      isSeasonallyAvailable: true,
      availableMonths: [11, 12, 1, 2],
    ),
    SeasonalProduct(
      id: '3',
      name: 'Industrial Fans',
      isSeasonallyAvailable: true,
      availableMonths: [3, 4, 5, 6, 7, 8],
    ),
  ];

  final List<String> _monthNames = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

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
          'Seasonal Availability',
          style: AppTextStyles.h2.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w900,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded, color: Colors.white),
            onPressed: () {
              // Add new seasonal product
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Info Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Manage Seasonal Products',
                    style: AppTextStyles.h3.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Set availability periods for seasonal products to auto-enable/disable listings',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: Colors.white.withValues(alpha: 0.9),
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
                  // Current Month Indicator
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.iconBgLeads,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.calendar_today_rounded,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Current Month',
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppColors.textTertiary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _monthNames[DateTime.now().month - 1],
                              style: AppTextStyles.h3.copyWith(
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Seasonal Products List
                  Text(
                    'Seasonal Products',
                    style: AppTextStyles.h3.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ..._products.map((product) => _buildProductCard(product)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(SeasonalProduct product) {
    final currentMonth = DateTime.now().month;
    final isCurrentlyAvailable = product.availableMonths.contains(currentMonth);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppColors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: AppTextStyles.bodyLarge.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: isCurrentlyAvailable
                                ? AppColors.success
                                : AppColors.error,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          isCurrentlyAvailable
                              ? 'Currently Available'
                              : 'Currently Unavailable',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: isCurrentlyAvailable
                                ? AppColors.success
                                : AppColors.error,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Switch(
                value: product.isSeasonallyAvailable,
                onChanged: (value) {
                  setState(() {
                    product.isSeasonallyAvailable = value;
                  });
                },
                activeThumbColor: AppColors.primary,
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 12),

          // Month Calendar
          Text(
            'Available Months',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textTertiary,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(12, (index) {
              final monthNumber = index + 1;
              final isAvailable = product.availableMonths.contains(monthNumber);
              final isCurrentMonth = monthNumber == currentMonth;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    if (isAvailable) {
                      product.availableMonths.remove(monthNumber);
                    } else {
                      product.availableMonths.add(monthNumber);
                    }
                  });
                },
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: isAvailable
                        ? AppColors.primary
                        : AppColors.background,
                    borderRadius: BorderRadius.circular(12),
                    border: isCurrentMonth
                        ? Border.all(color: AppColors.warning, width: 2)
                        : null,
                  ),
                  child: Center(
                    child: Text(
                      _monthNames[index],
                      style: AppTextStyles.bodySmall.copyWith(
                        color: isAvailable
                            ? Colors.white
                            : AppColors.textTertiary,
                        fontWeight: FontWeight.w900,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 16),

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    // Edit schedule
                  },
                  icon: const Icon(Icons.edit_outlined, size: 18),
                  label: const Text('Edit'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    // Save changes
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Seasonal schedule saved'),
                        backgroundColor: AppColors.success,
                      ),
                    );
                  },
                  icon: const Icon(Icons.save_outlined, size: 18),
                  label: const Text('Save'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Models
class SeasonalProduct {
  final String id;
  final String name;
  bool isSeasonallyAvailable;
  List<int> availableMonths;

  SeasonalProduct({
    required this.id,
    required this.name,
    required this.isSeasonallyAvailable,
    required this.availableMonths,
  });
}
