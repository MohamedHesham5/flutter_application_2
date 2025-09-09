import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseService {
  static final auth = FirebaseAuth.instance;
  static final db = FirebaseFirestore.instance;

  static CollectionReference<Map<String, dynamic>> usersCol() =>
      db.collection('users');
  static CollectionReference<Map<String, dynamic>> contentCol() =>
      db.collection('content');
  static CollectionReference<Map<String, dynamic>> categoriesCol() =>
      db.collection('categories');
}
