import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';

import 'providers/time_entry_provider.dart';
import 'screens/home_screen.dart';
import 'services/storage_factory.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await dotenv.load(fileName: '.env');
  } catch (_) {
    // Fallback to default configuration (sqflite) when .env is missing or empty.
  }

  final storageService = createStorageService();
  final timeEntryProvider = TimeEntryProvider(storageService);
  await timeEntryProvider.loadData();

  runApp(
    ChangeNotifierProvider.value(
      value: timeEntryProvider,
      child: const TimeTrackerApp(),
    ),
  );
}

class TimeTrackerApp extends StatelessWidget {
  const TimeTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Time Tracking',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3E897E),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
