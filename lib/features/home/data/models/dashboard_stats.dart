class DashboardStats {
  final int totalOrders;
  final int completedOrders;
  final int pendingOrders;
  final double todayEarnings;
  final double weeklyEarnings;
  final String onlineHours;

  const DashboardStats({
    required this.totalOrders,
    required this.completedOrders,
    required this.pendingOrders,
    required this.todayEarnings,
    required this.weeklyEarnings,
    required this.onlineHours,
  });
}
