import 'package:cloud_firestore/cloud_firestore.dart';

class HistoryModel {
  final String id;
  final String title;
  final int points;
  final DateTime date;
  final String type;

  const HistoryModel({
    required this.id,
    required this.title,
    required this.points,
    required this.date,
    this.type = "task",
  });


  factory HistoryModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return HistoryModel(
      id: map['id']?.toString() ?? '',
      title: map['title']?.toString() ?? '',
      points: map['points'] is int
          ? map['points']
          : int.tryParse(
              map['points']?.toString() ?? '0',
            ) ?? 0,

      date: DateTime.tryParse(
            map['date']?.toString() ?? '',
          ) ??
          DateTime.now(),

      type: map['type']?.toString() ?? "task",
    );
  }



  factory HistoryModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {

    final data = doc.data() ?? {};


    return HistoryModel(

      id: doc.id,

      title: data['title']?.toString() ?? '',


      points: data['points'] is int
          ? data['points']
          : int.tryParse(
              data['points']?.toString() ?? '0',
            ) ?? 0,


      date: (data['date'] as Timestamp?)?.toDate()
          ?? DateTime.now(),


      type: data['type']?.toString() ?? "task",

    );
  }



  Map<String, dynamic> toMap() {

    return {

      'id': id,

      'title': title,

      'points': points,

      'date': Timestamp.fromDate(date),

      'type': type,

    };

  }

}