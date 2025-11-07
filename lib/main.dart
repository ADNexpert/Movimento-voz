import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/emergency_contacts_screen.dart';
import 'screens/rights_info_screen.dart';
import 'screens/support_locations_screen.dart';
import 'screens/chat_support_screen.dart';

void main() {
  runApp(const MovimentoVozApp());
}

class MovimentoVozApp extends StatelessWidget {
  const MovimentoVozApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movimento Voz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B4F5B), // Cor vinho da logo
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const HomeScreen(),
      routes: {
        '/home': (context) => const HomeScreen(),
        '/emergency': (context) => const EmergencyContactsScreen(),
        '/rights': (context) => const RightsInfoScreen(),
        '/support': (context) => const SupportLocationsScreen(),
        '/chat': (context) => const ChatSupportScreen(),
      },
    );
  }
}
