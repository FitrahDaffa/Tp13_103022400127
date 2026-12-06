import 'package:cloud_firestore/cloud_firestore.dart';

class Controller {
  static final CollectionReference<Map<String, dynamic>> _usersCollection =
      FirebaseFirestore.instance.collection('users');
  static Stream<List<Map<String, dynamic>>> StreamUsers() {
    return _usersCollection.snapshots().map(
          (snapshot) => snapshot.docs
              .map((document) => {...document.data(), 'id': document.id})
              .toList(),
        );
  }
  static Future<void> createUsers(String name, String description) async {
    await _usersCollection.add({
      'name': name,
      'description': description,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
