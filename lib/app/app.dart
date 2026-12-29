import 'package:flutter/material.dart';
import 'package:pharmacy_erp/core/theme/app_theme.dart';
import 'package:pharmacy_erp/features/auth/presentation/screens/login_screen.dart';

class PharmacyErp extends StatefulWidget {
  const PharmacyErp({super.key});

  @override
  State<PharmacyErp> createState() => _PharmacyErpState();
}

class _PharmacyErpState extends State<PharmacyErp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MedCore ERP',
      debugShowCheckedModeBanner: false,
      
      home: const LoginScreen(),
    );
  }
}