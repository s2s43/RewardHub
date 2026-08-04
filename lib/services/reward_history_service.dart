import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/history_model.dart';



class HistoryService {

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;


  String get _uid =>
      FirebaseAuth.instance.currentUser!.uid;



  Stream<List<HistoryModel>> getHistory() {

    return _firestore
        .collection('users')
        .doc(_uid)
        .collection('history')
        .snapshots()
        .map((snapshot) {

      final list = snapshot.docs.map((doc) {

        return HistoryModel.fromFirestore(doc);

      }).toList();


      list.sort((a, b) =>
          b.date.compareTo(a.date));


      return list;

    });

  }




  Future<void> deleteHistory(String id) async {

    await _firestore
        .collection('users')
        .doc(_uid)
        .collection('history')
        .doc(id)
        .delete();

  }




  Future<void> clearHistory() async {

    final snapshot =
        await _firestore
            .collection('users')
            .doc(_uid)
            .collection('history')
            .get();


    for (final doc in snapshot.docs) {

      await doc.reference.delete();

    }

  }

}




class RewardHistoryService {


  static final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;



  static Future<void> addReward(
  String title,
  int points,
) async {

  final uid =
      FirebaseAuth.instance.currentUser!.uid;


  await _firestore
      .collection('users')
      .doc(uid)
      .collection('history')
      .add({

    'title': title,

    'points': points,

    'date': Timestamp.now(),

    'type': 'reward',

  });

}





  static Future<int> getRewardsCount(
      String uid) async {


    final snapshot =
        await _firestore
            .collection('users')
            .doc(uid)
            .collection('history')
            .get();


    return snapshot.docs.length;

  }

}