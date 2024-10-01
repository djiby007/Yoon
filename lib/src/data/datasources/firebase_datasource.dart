import 'dart:async';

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
        .transform(docTransformer(FirebaseUser.fromJson));
  }

  StreamTransformer<QuerySnapshot<Map<String, dynamic>>, List<T>>
      transformer<T>(T Function(Map<String, dynamic> json) fromJson) {
    return StreamTransformer<QuerySnapshot<Map<String, dynamic>>,
        List<T>>.fromHandlers(
      handleData: (QuerySnapshot data, EventSink<List<T>> sink) {
        List snaps =
            data.docs.map((doc) => {'id': doc.id, 'data': doc.data()}).toList();
        final values = snaps.map((json) {
          return fromJson(json);
        }).toList();

        sink.add(values);
      },
    );
  }

  StreamTransformer<DocumentSnapshot<Map<String, dynamic>>, T>
      docTransformer<T>(T Function(Map<String, dynamic> json) fromJson) {
    return StreamTransformer<DocumentSnapshot<Map<String, dynamic>>,
        T>.fromHandlers(
      handleData:
          (DocumentSnapshot<Map<String, dynamic>> data, EventSink<T> sink) {
        var json = {'id': data.id, 'data': data.data()};
        print(json['data']);
        sink.add(fromJson(json));
      },
    );
  }
}
