// TODO: Define dashboard data entities.
class DashboardData {
  final double todaySales;
  final int totalTransactions;
  final int totalProducts;
  final int lowStockCount;
  final int expiringCount;

  DashboardData({

    required this.todaySales,
    
    required this.totalTransactions,
    required this.totalProducts,
    required this.lowStockCount,
    required this.expiringCount,
  });
}