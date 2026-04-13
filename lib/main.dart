import 'package:flutter/material.dart';
import 'screens/fine_status_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/home_screen.dart';
import 'screens/location_screen.dart';
import 'screens/voter_result_screen.dart';

void main() {
  runApp(const OnpeApp());
}

class OnpeApp extends StatelessWidget {
  const OnpeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ONPE UI',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue.shade800),
        useMaterial3: true,
      ),
      initialRoute: HomeScreen.routeName,
      routes: {
        HomeScreen.routeName: (_) => const HomeScreen(),
        VoterResultScreen.routeName: (_) => const VoterResultScreen(),
        GuideScreen.routeName: (_) => const GuideScreen(),
        FineStatusScreen.routeName: (_) => const FineStatusScreen(),
        LocationScreen.routeName: (_) => const LocationScreen(),
      },
    );
  }
}
