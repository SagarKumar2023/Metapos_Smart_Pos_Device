import 'dart:io';
import 'package:flutter/material.dart';
import 'package:metapos_mini/screens/auth_screens/business_code_login_screen/business_code_login_screen.dart';
import 'package:metapos_mini/screens/controller/app_provider.dart';
import 'package:metapos_mini/utils/Hive_utils/Hive_Servce_Init.dart';
import 'package:metapos_mini/utils/preference/shared_preferences.dart';
import 'package:provider/provider.dart';

void main() async {
  // 1. Required when making async calls before runApp()
  WidgetsFlutterBinding.ensureInitialized();

  HttpOverrides.global = MyHttpOverrides();

  // 2. Initialize your SharedPreferences wrapper
  await Prefs.init();
  await HiveServiceInit.init();

  // 3. Now run the app safely
  runApp(
    MultiProvider(
      providers: AppProviders.providers,
      child: const MyApp(),
    ),
  );
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Metapos SAAS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // home: NewsScreen(),
      //home:ManagerLoginScreen()
      home: BusinessCodeLoginScreen(),
    );
  }
}