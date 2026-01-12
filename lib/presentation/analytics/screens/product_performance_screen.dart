import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../common/widgets/metric_card.dart';
import '../../common/widgets/chart_container.dart';

class ProductPerformanceScreen extends StatefulWidget {
  const ProductPerformanceScreen({super.key});

  @override
  State<ProductPerformanceScreen> createState() =>
      _ProductPerformanceScreenState();
}

class _ProductPerformanceScreenState extends State<ProductPerformanceScreen> {
  String _selectedProduct = 'Heavy Duty Lathe Machine';

  final List<String> _products = [
    'Heavy Duty Lathe Machine',
    'CNC Milling Machine',
    'Industrial Drill Press',
    'Metal Cutting Saw',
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
          'Product Performance',
          style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.w900),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProductSelector(),
            const SizedBox(height: 24),
            _buildMetricsGrid(),
            const SizedBox(height: 24),
            ChartContainer(
              title: 'Views vs Enquiries',
              subtitle: 'Last 30 days',
              height: 250,
              chart: _buildPerformanceChart(),
            ),
            const SizedBox(height: 24),
            _buildTopProducts(),
          ],
        ),
      ),
    );
  }

  Widget _buildProductSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: AppColors.softShadow,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedProduct,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.primary),
          items: _products.map((product) {
            return DropdownMenuItem(value: product, child: Text(product));
          }).toList(),
          onChanged: (value) => setState(() => _selectedProduct = value!),
        ),
      ),
    );
  }

  Widget _buildMetricsGrid() {
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 0.9,
      children: [
        MetricCard(
          title: 'Views',
          value: '842',
          icon: Icons.visibility,
          trend: '+12%',
        ),
        MetricCard(
          title: 'Enquiries',
          value: '156',
          icon: Icons.message,
          iconColor: AppColors.success,
          backgroundColor: AppColors.success.withValues(alpha: 0.05),
          trend: '+8%',
        ),
        MetricCard(
          title: 'Conv. Rate',
          value: '18.5%',
          icon: Icons.trending_up,
          iconColor: const Color(0xFF8B5CF6),
          backgroundColor: const Color(0xFF8B5CF6).withValues(alpha: 0.05),
          trend: '+2.3%',
        ),
      ],
    );
  }

  Widget _buildPerformanceChart() {
    return BarChart(
      BarChartData(
        gridData: FlGridData(show: false),
        titlesData: FlTitlesData(
          leftTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                const weeks = ['W1', 'W2', 'W3', 'W4'];
                if (value.toInt() >= 0 && value.toInt() < weeks.length) {
                  return Text(
                    weeks[value.toInt()],
                    style: AppTextStyles.bodySmall.copyWith(fontSize: 10),
                  );
                }
                return const Text('');
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        barGroups: [
          _buildBarGroup(0, 180, 35),
          _buildBarGroup(1, 220, 42),
          _buildBarGroup(2, 195, 38),
          _buildBarGroup(3, 247, 45),
        ],
      ),
    );
  }

  BarChartGroupData _buildBarGroup(int x, double views, double enquiries) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: views,
          color: AppColors.primary.withValues(alpha: 0.3),
          width: 20,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
        ),
        BarChartRodData(
          toY: enquiries,
          color: AppColors.primary,
          width: 20,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
        ),
      ],
    );
  }

  Widget _buildTopProducts() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppColors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Top Performing Products',
            style: AppTextStyles.h3.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 16),
          _buildProductRank(1, 'Heavy Duty Lathe Machine', 842, 156),
          _buildProductRank(2, 'CNC Milling Machine', 723, 128),
          _buildProductRank(3, 'Industrial Drill Press', 654, 112),
        ],
      ),
    );
  }

  Widget _buildProductRank(int rank, String name, int views, int enquiries) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: rank == 1
                  ? const Color(0xFFF59E0B).withValues(alpha: 0.1)
                  : AppColors.textTertiary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '$rank',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: rank == 1
                      ? const Color(0xFFF59E0B)
                      : AppColors.textSecondary,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '$views views • $enquiries enquiries',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
