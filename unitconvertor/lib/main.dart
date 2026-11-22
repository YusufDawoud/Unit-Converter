import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'state/converter_controller.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final controller = ConverterController();
  await controller.init();
  runApp(MultiConverterApp(controller: controller));
}

class MultiConverterApp extends StatelessWidget {
  final ConverterController controller;

  const MultiConverterApp({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return MaterialApp(
          title: 'Multi Converter',
          debugShowCheckedModeBanner: false,
          themeMode: controller.themeMode,
          theme: AppTheme.lightTheme(),
          darkTheme: AppTheme.darkTheme(),
          home: HomeScreen(controller: controller),
        );
      },
    );
  }
}
