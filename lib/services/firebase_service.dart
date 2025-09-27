import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class FirebaseService {
  static FirebaseAuth get auth => FirebaseAuth.instance;
  static FirebaseFirestore get firestore => FirebaseFirestore.instance;
  static FirebaseStorage get storage => FirebaseStorage.instance;

  static Future<void> initialize() async {
    // Configure Firestore settings
    firestore.settings = const Settings(
      persistenceEnabled: true,
      cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
    );
  }

  // Auth helpers
  static User? get currentUser => auth.currentUser;
  static String? get currentUserId => currentUser?.uid;
  static bool get isAuthenticated => currentUser != null;

  // Collection references
  static CollectionReference get usersCollection =>
      firestore.collection('users');

  static CollectionReference get habitsCollection =>
      firestore.collection('habits');

  static CollectionReference get habitLogsCollection =>
      firestore.collection('habit_logs');

  static CollectionReference userHabits(String userId) =>
      usersCollection.doc(userId).collection('habits');

  static CollectionReference userHabitLogs(String userId) =>
      usersCollection.doc(userId).collection('habit_logs');
}
