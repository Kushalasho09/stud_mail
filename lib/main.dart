import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Import your views
import 'package:stud_mail/views/splash_view.dart';
import 'package:stud_mail/views/api_key_view.dart';
import 'package:stud_mail/views/home_view.dart';
import 'package:stud_mail/views/result_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const StudMailApp());
}

class StudMailApp extends StatelessWidget {
  const StudMailApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Stud Mail',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        fontFamily: 'KantumruyPro',

        // ✅ Font weights are fixed, but sizes will be set manually in UI
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontWeight: FontWeight.w700),
          titleLarge: TextStyle(fontWeight: FontWeight.w600),
          titleMedium: TextStyle(fontWeight: FontWeight.w500),
          bodyLarge: TextStyle(fontWeight: FontWeight.w400),
          bodyMedium: TextStyle(fontWeight: FontWeight.w400),
          labelLarge: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),

      initialRoute: '/splash',
      getPages: [
        GetPage(name: '/splash', page: () => const SplashView()),
        GetPage(name: '/apikey', page: () => const ApiKeyView()),
        GetPage(name: '/home', page: () => const HomeView()),
        GetPage(name: '/result', page: () => const ResultView()),
      ],
    );
  }
}
