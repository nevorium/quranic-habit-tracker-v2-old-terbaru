import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quranic_habit_tracker/app/app.dart';
import 'package:quranic_habit_tracker/firebase_options.dart';
import 'package:quranic_habit_tracker/services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize Notifications
  await NotificationService().init();

  runApp(
    const ProviderScope(
      child: QuranicHabitTrackerApp(),
    ),
  );
}
