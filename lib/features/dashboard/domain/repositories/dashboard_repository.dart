// TODO: Define the dashboard repository contract.
import '../entities/dashboard_data.dart';

abstract class DashboardRepository {
  Future<DashboardData> getDashboardData();
}