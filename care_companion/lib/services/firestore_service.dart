import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Save or update user profile data in Firestore
  Future<void> saveUserProfile({
    required String uid,
    required String name,
    required int age,
    required String bloodGroup,
    required String email,
  }) async {
    await _db.collection('users').doc(uid).set(
      {
        'name': name,
        'age': age,
        'bloodGroup': bloodGroup,
        'email': email,
        'updatedAt': FieldValue.serverTimestamp(),
        'createdAt': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );
  }

  /// Get user profile data
  Future<Map<String, dynamic>?> getUserProfile(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();
    return doc.exists ? doc.data() : null;
  }

  /// Save risk assessment result
  Future<void> saveRiskAssessment({
    required String uid,
    required Map<int, String> answers,
    required int score,
  }) async {
    await _db
        .collection('users')
        .doc(uid)
        .collection('risk_assessments')
        .add({
      'answers': answers.map(
        (key, value) => MapEntry(key.toString(), value),
      ),
      'score': score,
      'takenAt': FieldValue.serverTimestamp(),
    });
  }

  /// Save mood check-in
  Future<void> saveMoodCheckIn({
    required String uid,
    required String mood,
  }) async {
    await _db
        .collection('users')
        .doc(uid)
        .collection('mood_checkins')
        .add({
      'mood': mood,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}
