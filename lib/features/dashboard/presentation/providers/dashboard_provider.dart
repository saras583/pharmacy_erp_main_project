// TODO: Implement dashboard state management.
import 'package:material_ui/material_ui.dart';
import 'package:pharmacy_erp/features/dashboard/domain/entities/dashboard_data.dart';
import 'package:pharmacy_erp/features/dashboard/domain/usecases/get_dashboard_data.dart';

class DashboardProvider extends ChangeNotifier {
  final GetDashboardData getDashboardData;

  DashboardProvider(this.getDashboardData);

  DashboardData? dashboardData;

  bool isloading = false;
  String? errorMessage;

  Future<void> loadDashboard() async {
    isloading = true;
    errorMessage = null;

    notifyListeners();

    try {
      dashboardData = await getDashboardData();
    } catch (e) {
      errorMessage = 'unable to dahborddata';
    }

    isloading = false;
    notifyListeners();
  }
}
