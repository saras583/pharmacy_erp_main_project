// TODO: Implement the get dashboard data use case.
import '../entities/dashboard_data.dart';
import '../repositories/dashboard_repository.dart';

class GetDashboardData {
  
  final DashboardRepository repository;

  GetDashboardData(this.repository);

  Future<DashboardData> call() async {
    return await repository.getDashboardData();
  }
}