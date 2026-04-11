import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smart_expnase_tracker/firebase_options.dart';
import 'package:smart_expnase_tracker/provider/auth_provider.dart';
import 'package:smart_expnase_tracker/provider/category_provider.dart';
import 'package:smart_expnase_tracker/provider/expanse_provider.dart';
import 'package:smart_expnase_tracker/provider/image_provider.dart';
import 'package:smart_expnase_tracker/screens/navigation_bar.dart';
import 'package:smart_expnase_tracker/screens/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
   await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
   );
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CategoryProvider()),
        ChangeNotifierProvider(create: (_) => ExpanseProvider()),
        ChangeNotifierProvider(create: (_) => ImageProviderModel()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),
         routes: {
    '/HomePageWithNavBar': (context) => HomePageWithNavBar(),
  },
      ),
    );
  }
}

