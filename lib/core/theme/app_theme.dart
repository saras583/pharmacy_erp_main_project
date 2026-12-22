// TODO: Define application themes.
import 'package:material_ui/material_ui.dart';

class AppTheme {


static ThemeData get  lightTheme{

  return ThemeData(
    useMaterial3: true,

    colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF087F8C)),

    scaffoldBackgroundColor: Color(0xFFF5F7FA),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: false,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    )
  );
}


}