import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:veronica/providers/app_provider.dart';
import 'package:veronica/screens/splash_screen.dart';
import 'package:veronica/utils/theme.dart';

void main() {
  // Ensures that widget binding is initialized before running the app.
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Using ChangeNotifierProvider to manage the app's state.
    return ChangeNotifierProvider(
      create: (context) => AppProvider(),
      child: MaterialApp(
        title: 'Veronica',
        theme: AppTheme.lightTheme,
        debugShowCheckedModeBanner: false,
        home: const SplashScreen(),
      ),
    );
  }
}