import '../../domain/entities/dashboard_data.dart';

class DashboardLocalDataSource {
  Future<DashboardData> getDashboardData() async {
    // Temporary demo data until a real dashboard data source is connected.
    return DashboardData(
      todaySales: 24580.75,
      totalTransactions: 42,
      totalProducts: 1280,
      lowStockCount: 8,
      expiringCount: 3,
    );
  }
}
