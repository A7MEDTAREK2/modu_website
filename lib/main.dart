import 'package:flutter/material.dart';
import 'core/constans/app_constants.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_text_styles.dart';
import 'feature/home/pre/page/home_page.dart';

void main() {
  runApp(const ModuOfficialApp());
}

class ModuOfficialApp extends StatefulWidget {
  const ModuOfficialApp({super.key});

  @override
  State<ModuOfficialApp> createState() => _ModuOfficialAppState();
}

class _ModuOfficialAppState extends State<ModuOfficialApp> {
  // Default to Arabic RTL for MODU's customers, with 1-click EN toggle
  bool _isArabic = true;

  void _toggleLocale() {
    setState(() => _isArabic = !_isArabic);
  }

  @override
  Widget build(BuildContext context) {
    return LocaleScope(
      isArabic: _isArabic,
      toggleLocale: _toggleLocale,
      child: MaterialApp(
        title: AppConstants.appTitle,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: ColorConstants.background,
          primaryColor: ColorConstants.primary,
          colorScheme: const ColorScheme.dark(
            primary: ColorConstants.primary,
            secondary: ColorConstants.lightBlue,
            surface: ColorConstants.surface,
          ),
          useMaterial3: true,
        ),
        builder: (context, child) {
          return Directionality(
            textDirection: _isArabic ? TextDirection.rtl : TextDirection.ltr,
            child: child ?? const SizedBox.shrink(),
          );
        },
        home: const HomePage(),
      ),
    );
  }
}
