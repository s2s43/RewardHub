import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/task_model.dart';
import '../services/history_service.dart';
import '../services/points_service.dart';
import '../services/tasks_service.dart';
import '../widgets/task_card.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}


class _TasksScreenState extends State<TasksScreen> {

  List<TaskModel> tasks = [];
  List<String> completedTasks = [];

  bool loading = true;
  String? error;



  @override
  void initState() {
    super.initState();
    loadTasks();
  }




  Future<void> loadTasks() async {

    try {

      final user =
          FirebaseAuth.instance.currentUser;


      if (user == null) {

        if (!mounted) return;

        setState(() {

          loading = false;

          error = "User not logged in";

        });

        return;
      }



      final result =
          await TasksService.getTasks();



      debugPrint(
        "TASKS COUNT = ${result.length}",
      );



      final completed =
          await TasksService.getCompletedTasks(
            user.uid,
          );



      if (!mounted) return;



      setState(() {

        tasks = result;

        completedTasks = completed;

        loading = false;

      });



    } catch (e) {


      debugPrint(
        "TASK ERROR: $e",
      );



      if (!mounted) return;



      setState(() {

        loading = false;

        error = e.toString();

      });


    }

  }






  Future<void> completeTask(
      TaskModel task,
      ) async {


    final user =
        FirebaseAuth.instance.currentUser;



    if (user == null) return;



    if (completedTasks.contains(task.id)) {
      return;
    }




    await TasksService.completeTask(
      user.uid,
      task.id,
    );



    await PointsService.addPoints(
      user.uid,
      task.points,
    );



    await HistoryService().addHistory(
      title: task.title,
      points: task.points,
    );



    if (!mounted) return;



    setState(() {

      completedTasks.add(task.id);

    });



    ScaffoldMessenger.of(context)
        .showSnackBar(

      SnackBar(

        content: Text(
          "+${task.points} Points Earned",
        ),

      ),

    );


  }  @override
  Widget build(BuildContext context) {

    if (loading) {

      return const Center(

        child:
        CircularProgressIndicator(),

      );

    }



    if (error != null) {

      return Center(

        child: Text(
          error!,
          textAlign: TextAlign.center,
        ),

      );

    }




    if (tasks.isEmpty) {

      return RefreshIndicator(

        onRefresh: loadTasks,

        child: ListView(

          children: const [

            SizedBox(
              height: 250,
            ),

            Center(

              child: Text(
                "No Tasks Found",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

            ),

          ],

        ),

      );

    }




    final done = completedTasks
        .where(
          (id) => tasks.any(
            (task) => task.id == id,
          ),
        )
        .length;


    final total = tasks.length;




    return RefreshIndicator(

      onRefresh: loadTasks,


      child: ListView(

        padding:
        const EdgeInsets.all(20),


        children: [


          Container(

            padding:
            const EdgeInsets.all(20),


            decoration: BoxDecoration(

              borderRadius:
              BorderRadius.circular(22),


              gradient:
              const LinearGradient(

                colors: [

                  Color(0xff2563EB),

                  Color(0xff4F46E5),

                ],

              ),

            ),


            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,


              children: [


                const Text(

                  "Today's Tasks",

                  style: TextStyle(

                    color: Colors.white,

                    fontSize: 24,

                    fontWeight:
                    FontWeight.bold,

                  ),

                ),



                const SizedBox(
                  height: 8,
                ),



                Text(

                  "$done of $total completed",

                  style:
                  const TextStyle(

                    color:
                    Colors.white70,

                  ),

                ),



                const SizedBox(
                  height: 15,
                ),



                LinearProgressIndicator(

                  value:
                  total == 0
                      ? 0
                      : done / total,

                  minHeight: 8,

                ),


              ],

            ),

          ),



          const SizedBox(
            height: 25,
          ),




          ...tasks.map(

                (task) => TaskCard(

              task: task,


              completed:
              completedTasks.contains(
                task.id,
              ),


              onComplete: () =>
                  completeTask(task),

            ),

          ),


        ],

      ),

    );

  }

}