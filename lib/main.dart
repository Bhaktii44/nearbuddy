import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:nearbuddy/custom_providers.dart';
import 'package:nearbuddy/login_page.dart';
import 'package:nearbuddy/search_page.dart';
import 'package:provider/provider.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => EditUserProfileProvider()),
          ChangeNotifierProvider(create: (context) => UserProvider()),
        ],
        child: const MyApp(),
      ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: LoginPage(),
      // home: SearchPage(),
      // home: CreateAccountPage(),
    );
  }
}
