import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/history_model.dart';


class HistoryService {

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;


  String get _uid =>
      FirebaseAuth.instance.currentUser!.uid;



  //==============================
  // جلب السجل بشكل مباشر Live
  //==============================

  Stream<List<HistoryModel>> getHistory() {

    return _firestore
        .collection('users')
        .doc(_uid)
        .collection('history')
        .orderBy(
          'date',
          descending: true,
        )
        .snapshots()
        .map((snapshot) {

      return snapshot.docs
          .map(
            (doc) =>
            HistoryModel.fromFirestore(doc),
      )
          .toList();

    });

  }



  //==============================
  // إضافة سجل جديد
  //==============================

  Future<void> addHistory({

    required String title,

    required int points,

  }) async {


    await _firestore
        .collection('users')
        .doc(_uid)
        .collection('history')
        .add({

      'title': title,

      'points': points,

      'type': 'reward',

      'date':
      FieldValue.serverTimestamp(),

    });


  }




  //==============================
  // حذف عنصر واحد
  //==============================

  Future<void> deleteHistory(
      String id,
      ) async {


    await _firestore
        .collection('users')
        .doc(_uid)
        .collection('history')
        .doc(id)
        .delete();


  }





  //==============================
  // حذف كل السجل
  //==============================

  Future<void> clearHistory() async {


    final snapshot =
    await _firestore
        .collection('users')
        .doc(_uid)
        .collection('history')
        .get();



    for(final doc in snapshot.docs){

      await doc.reference.delete();

    }


  }


}