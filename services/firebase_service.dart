import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

abstract final class FirebaseService {
  static const databaseId = 'planejaai';

  static FirebaseFirestore? _firestore;

  static FirebaseFirestore get firestore {
    _firestore ??= FirebaseFirestore.instanceFor(
      app: Firebase.app(),
      databaseId: databaseId,
    );
    return _firestore!;
  }

  static CollectionReference<Map<String, dynamic>> userTasks(String userId) {
    return firestore.collection('users').doc(userId).collection('tasks');
  }
}
