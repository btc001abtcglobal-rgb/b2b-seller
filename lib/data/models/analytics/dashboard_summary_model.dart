class DashboardSummaryModel {
  final double totalRevenue;
  final int totalOrders;
  final int totalLeads;
  final int profileViews;
  final double revenueGrowth;

  DashboardSummaryModel({
    required this.totalRevenue,
    required this.totalOrders,
    required this.totalLeads,
    required this.profileViews,
    required this.revenueGrowth,
  });

  factory DashboardSummaryModel.fromJson(Map<String, dynamic> json) {
    return DashboardSummaryModel(
      totalRevenue: (json['total_revenue'] ?? 0).toDouble(),
      totalOrders: json['total_orders'] ?? 0,
      totalLeads: json['total_leads'] ?? 0,
      profileViews: json['profile_views'] ?? 0,
      revenueGrowth: (json['revenue_growth'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_revenue': totalRevenue,
      'total_orders': totalOrders,
      'total_leads': totalLeads,
      'profile_views': profileViews,
      'revenue_growth': revenueGrowth,
    };
  }
}
