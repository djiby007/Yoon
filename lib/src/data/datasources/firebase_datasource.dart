import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_client_mobile/src/domaine/entities/firebase/firebase_user.dart';

class FirebaseDatasource {
  FirebaseFirestore firestore;
  FirebaseDatasource(this.firestore);

  Stream<FirebaseUser> getDriverRide(String id) {
    return firestore
        .collection('users')
        .doc(id)
        .snapshots()
        .map((event) => FirebaseUser.fromJson(event.data()!));

    /*  return firestore.collection('users').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => FirebaseUser.fromJson(doc.data())).toList()); */
  }
}
