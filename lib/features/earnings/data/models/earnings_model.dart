class DailyEarning {
  final DateTime date;
  final double amount;
  final int deliveries;

  const DailyEarning({
    required this.date,
    required this.amount,
    required this.deliveries,
  });
}

class EarningsModel {
  final double totalEarnings;
  final double todayEarnings;
  final double weeklyEarnings;
  final double monthlyEarnings;
  final int rewardPoints;
  final int totalDeliveries;
  final List<DailyEarning> dailyBreakdown;

  const EarningsModel({
    required this.totalEarnings,
    required this.todayEarnings,
    required this.weeklyEarnings,
    required this.monthlyEarnings,
    required this.rewardPoints,
    required this.totalDeliveries,
    required this.dailyBreakdown,
  });
}
