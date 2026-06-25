import '../../../domain/entities/analytics/dashboard_summary.dart';

class DashboardSummaryModel extends DashboardSummary {
  DashboardSummaryModel({
    required super.totalRevenue,
    required super.totalOrders,
    required super.totalLeads,
    required super.profileViews,
    required super.revenueGrowth,
    super.trustScore,
    super.categoryRank,
    super.categoryName,
    super.conversionRate,
  });

  factory DashboardSummaryModel.fromJson(Map<String, dynamic> json) {
    return DashboardSummaryModel(
      totalRevenue: (json['total_sales'] ?? json['total_revenue'] ?? 0)
          .toDouble(),
      totalOrders: json['total_orders'] ?? 0,
      totalLeads: json['total_leads'] ?? 0,
      profileViews: json['profile_views'] ?? 0,
      revenueGrowth: (json['revenue_growth'] ?? 0).toDouble(),
      conversionRate: (json['conversion_rate'] ?? 0).toDouble(),
      trustScore: (json['trust_score'] ?? 0.0).toDouble(),
      categoryRank: json['category_rank'] ?? 0,
      categoryName: json['category_name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_revenue': totalRevenue,
      'total_orders': totalOrders,
      'total_leads': totalLeads,
      'profile_views': profileViews,
      'revenue_growth': revenueGrowth,
      'trust_score': trustScore,
      'category_rank': categoryRank,
      'category_name': categoryName,
      'conversion_rate': conversionRate,
    };
  }
}
