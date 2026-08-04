import 'package:flutter/material.dart';

import '../models/task_model.dart';

class TaskCard extends StatelessWidget {

  final TaskModel task;
  final bool completed;
  final VoidCallback? onComplete;


  const TaskCard({
    super.key,
    required this.task,
    required this.completed,
    this.onComplete,
  });



  @override
  Widget build(BuildContext context) {

    return Container(

      margin: const EdgeInsets.only(
        bottom: 16,
      ),

      padding: const EdgeInsets.all(16),


      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(20),

      ),


      child: Row(

        children: [


          const Icon(
            Icons.task_alt,
            color: Colors.blue,
            size: 40,
          ),



          const SizedBox(
            width: 15,
          ),



          Expanded(

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,


              children: [


                Text(

                  task.title,

                  style:
                  const TextStyle(

                    fontSize: 17,

                    fontWeight:
                    FontWeight.bold,

                  ),

                ),



                const SizedBox(
                  height: 6,
                ),



                Text(
                  task.description,
                  maxLines: 2,
                  overflow:
                  TextOverflow.ellipsis,
                ),



                const SizedBox(
                  height: 8,
                ),



                Text(

                  "${task.points} Points",

                  style:
                  const TextStyle(

                    color: Colors.orange,

                    fontWeight:
                    FontWeight.bold,

                  ),

                ),


              ],

            ),

          ),



          const SizedBox(
            width: 10,
          ),



          SizedBox(

            width: 80,

            child: ElevatedButton(

              onPressed:
              completed
                  ? null
                  : onComplete,


              child: Text(

                completed
                    ? "Done"
                    : "Start",

                style:
                const TextStyle(
                  fontSize: 12,
                ),

              ),

            ),

          ),


        ],

      ),

    );

  }

}