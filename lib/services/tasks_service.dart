import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/task_model.dart';
import 'achievement_service.dart';


class TasksService {

  static final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;



  static Future<List<TaskModel>> getTasks() async {

    final snapshot =
        await _firestore
            .collection('tasks')
            .get();



    print("FOUND TASKS: ${snapshot.docs.length}");



    return snapshot.docs.map((doc) {

      final data = doc.data();


      print("DOC ID: ${doc.id}");
      print(data);



      return TaskModel(

        id: doc.id,

        title:
        data['title'] ?? '',


        description:
        data['description'] ?? '',


        points:
        data['points'] ?? 0,

      );


    }).toList();


  }






  static Future<List<String>> getCompletedTasks(
      String uid
      ) async {


    final userDoc =
        await _firestore
            .collection('users')
            .doc(uid)
            .get();



    if (!userDoc.exists) {

      return [];

    }



    final data =
        userDoc.data();



    final completed =
        List<String>.from(
          data?['completedTasks'] ?? [],
        );




    // جلب المهام الحالية فقط
    final tasksSnapshot =
        await _firestore
            .collection('tasks')
            .get();



    final currentTaskIds =
        tasksSnapshot.docs
            .map(
              (doc) => doc.id,
            )
            .toSet();




    // حذف المهام القديمة من الحساب
    return completed
        .where(
          (id) =>
              currentTaskIds.contains(id),
        )
        .toList();


  }









  static Future<void> completeTask(
      String uid,
      String taskId
      ) async {



    await _firestore
        .collection('users')
        .doc(uid)
        .set(

      {

        "completedTasks":
        FieldValue.arrayUnion(
            [taskId]
        ),

      },

      SetOptions(
        merge:true,
      ),

    );





    final completed =
        await getCompletedTasks(uid);





    await AchievementService
        .updateTaskProgress(
        uid,
        completed.length,
    );


  }



}