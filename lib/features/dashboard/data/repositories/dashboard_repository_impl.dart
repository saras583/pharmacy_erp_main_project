import '../../domain/entities/dashboard_data.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../datasourses/dashboard_local_datasource.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  const DashboardRepositoryImpl(this.localDataSource);

  final DashboardLocalDataSource localDataSource;

  @override
  Future<DashboardData> getDashboardData() {
    return localDataSource.getDashboardData();
  }
}
