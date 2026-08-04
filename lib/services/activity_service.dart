import 'package:cloud_firestore/cloud_firestore.dart';

class ActivityService {

  static final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;



  static Future<void> addActivity(
    String uid,
    String title,
    String subtitle,
    String type,
  ) async {


    await _firestore
        .collection('users')
        .doc(uid)
        .collection('activities')
        .add({

      "title": title,

      "subtitle": subtitle,

      "type": type,

      "date": DateTime.now().toIso8601String(),

    });


  }





  static Stream<QuerySnapshot> getActivities(
      String uid,
      ) {

    return _firestore
        .collection('users')
        .doc(uid)
        .collection('activities')
        .orderBy(
          "date",
          descending: true,
        )
        .snapshots();

  }



}