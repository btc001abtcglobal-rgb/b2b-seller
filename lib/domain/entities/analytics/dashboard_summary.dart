class DashboardSummary {
  final double totalRevenue;
  final int totalOrders;
  final int totalLeads;
  final int profileViews;
  final double revenueGrowth;
  final double trustScore;
  final int categoryRank;
  final String categoryName;
  final double conversionRate;

  DashboardSummary({
    required this.totalRevenue,
    required this.totalOrders,
    required this.totalLeads,
    required this.profileViews,
    required this.revenueGrowth,
    this.trustScore = 0.0,
    this.categoryRank = 0,
    this.categoryName = '',
    this.conversionRate = 0.0,
  });
}
