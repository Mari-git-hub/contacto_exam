import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoneService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  //crear
  Future<void> addconta(
    String id,
    String name,
    String phone,
    String email,
    bool favorite,
  ) async {
    await _db.collection('contact').add({
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'favorite': favorite,
      'createdAt': DateTime.now(),
    });
  }

  //LEER
  Stream<QuerySnapshot> getcontaStream() {
    return _db
        .collection('contact')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  //actuali
  Future<void> updateconta(
    String id,
    String name,
    String phone,
    String email,
    bool favorite,
  ) async {
    await _db.collection('contact').doc(id).update({
      ' id ': id,
      'name': name,
      'phone': phone,
      'email': email,
      'favorite': favorite,
    });
  }

  //eliminar
  Future<void> deleteconta(String id) async {
    await _db.collection('contact').doc(id).delete();
  }
}
