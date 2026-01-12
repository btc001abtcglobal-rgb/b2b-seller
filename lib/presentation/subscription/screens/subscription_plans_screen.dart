import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../routes/route_names.dart';
import '../../common/widgets/plan_card.dart';

class SubscriptionPlansScreen extends StatefulWidget {
  const SubscriptionPlansScreen({super.key});

  @override
  State<SubscriptionPlansScreen> createState() =>
      _SubscriptionPlansScreenState();
}

class _SubscriptionPlansScreenState extends State<SubscriptionPlansScreen> {
  bool _isYearly = false;

  final List<Map<String, dynamic>> _plans = [
    {
      'name': 'Free',
      'monthlyPrice': 0.0,
      'yearlyPrice': 0.0,
      'features': [
        'Up to 10 Products',
        '50 Leads per month',
        'Basic Analytics',
        'Email Support',
      ],
      'isPopular': false,
    },
    {
      'name': 'Basic',
      'monthlyPrice': 999.0,
      'yearlyPrice': 9990.0,
      'features': [
        'Up to 100 Products',
        '200 Leads per month',
        'Advanced Analytics',
        'Priority Email Support',
        'Featured Products (5)',
      ],
      'isPopular': false,
    },
    {
      'name': 'Pro',
      'monthlyPrice': 2999.0,
      'yearlyPrice': 29990.0,
      'features': [
        'Unlimited Products',
        '500 Leads per month',
        'Premium Analytics',
        '24/7 Phone Support',
        'Featured Products (20)',
        'Verified Badge',
        'Top Search Ranking',
      ],
      'isPopular': true,
    },
    {
      'name': 'Enterprise',
      'monthlyPrice': 9999.0,
      'yearlyPrice': 99990.0,
      'features': [
        'Unlimited Everything',
        'Unlimited Leads',
        'Custom Analytics',
        'Dedicated Account Manager',
        'Unlimited Featured Products',
        'Premium Verified Badge',
        'Guaranteed Top Ranking',
        'API Access',
      ],
      'isPopular': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Subscription Plans',
          style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.w900),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pushNamed(context, RouteNames.currentPlan),
            child: const Text('Current Plan'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(
              'Choose the perfect plan for your business',
              style: AppTextStyles.h3.copyWith(
                fontWeight: FontWeight.w900,
                fontSize: 20,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Upgrade anytime. Cancel anytime. No hidden fees.',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            _buildBillingToggle(),
            const SizedBox(height: 32),
            ..._plans.map(
              (plan) => PlanCard(
                name: plan['name'],
                price: _isYearly ? plan['yearlyPrice'] : plan['monthlyPrice'],
                billingCycle: _isYearly ? 'year' : 'month',
                features: List<String>.from(plan['features']),
                isPopular: plan['isPopular'],
                isCurrent: plan['name'] == 'Free', // Mock: Free is current
                onTap: () => _selectPlan(plan),
              ),
            ),
            const SizedBox(height: 16),
            _buildComparisonButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildBillingToggle() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _isYearly = false),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: !_isYearly ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: !_isYearly ? AppColors.softShadow : null,
                ),
                child: Text(
                  'Monthly',
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    color: !_isYearly
                        ? AppColors.primary
                        : AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _isYearly = true),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _isYearly ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: _isYearly ? AppColors.softShadow : null,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Yearly',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        color: _isYearly
                            ? AppColors.primary
                            : AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.success,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'Save 17%',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComparisonButton() {
    return OutlinedButton.icon(
      onPressed: () {
        // Show comparison modal
      },
      icon: const Icon(Icons.compare_arrows),
      label: const Text('Compare All Features'),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primary,
        side: const BorderSide(color: AppColors.primary),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  void _selectPlan(Map<String, dynamic> plan) {
    if (plan['name'] == 'Free') return; // Already on free plan

    Navigator.pushNamed(context, RouteNames.upgradePlan, arguments: plan);
  }
}
