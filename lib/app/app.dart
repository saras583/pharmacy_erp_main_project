// TODO: Implement the application root widget.

import 'package:material_ui/material_ui.dart';
import 'package:pharmacy_erp/core/theme/app_theme.dart';

class PharmacyErp extends StatefulWidget {
  const PharmacyErp({super.key});

  @override
  State<PharmacyErp> createState() => _PharmacyErpState();
}

class _PharmacyErpState extends State<PharmacyErp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pharmacy ERP',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,

      home: Scaffold(
        body:  Center(child: Text(
            'Pharmacy ERP',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
        )));
      
    

  }
}