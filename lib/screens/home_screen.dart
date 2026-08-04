import '../services/level_service.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../services/points_service.dart';
import '../services/tasks_service.dart';

import 'tasks_screen.dart';
import 'rewards_screen.dart';
import 'history_screen.dart';
import 'profile_screen.dart';



class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();

}



class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {


  String? uid;

  int points = 0;

  int completedTasks = 0;

  String level = "Bronze 🥉";

  double progress = 0;


  late AnimationController animationController;





  @override
  void initState() {

    super.initState();


    uid = FirebaseAuth.instance.currentUser?.uid;


    animationController =
        AnimationController(

          vsync: this,

          duration:
          const Duration(milliseconds:800),

        );


    animationController.forward();


    loadData();

  }





  @override
  void dispose(){

    animationController.dispose();

    super.dispose();

  }





  Future<void> loadData() async {


    if(uid == null) return;



    final userPoints =
    await PointsService.getPoints(uid!);



    final tasks =
    await TasksService.getCompletedTasks(uid!);



    if(!mounted)return;



    setState(() {


      points = userPoints;

      completedTasks = tasks.length;

      updateLevel();


    });


  }





  void updateLevel(){


    if(points < 100){

      level="Bronze 🥉";

      progress=points/100;


    }else if(points < 500){

      level="Silver 🥈";

      progress=(points-100)/400;


    }else{

      level="Gold 🥇";

      progress=1;

    }


  }





  Widget statCard(
      IconData icon,
      Color color,
      String value,
      String title,
      ){

    return Expanded(

      child: Card(

        elevation:5,

        shape:
        RoundedRectangleBorder(

          borderRadius:
          BorderRadius.circular(20),

        ),

        child: Padding(

          padding:
          const EdgeInsets.all(20),

          child: Column(

            children:[


              Icon(

                icon,

                size:40,

                color:color,

              ),


              const SizedBox(height:10),


              Text(

                value,

                style:
                const TextStyle(

                  fontSize:28,

                  fontWeight:
                  FontWeight.bold,

                ),

              ),


              Text(title),

            ],

          ),

        ),

      ),

    );

  }







  Widget menuItem(
      String title,
      IconData icon,
      VoidCallback action,
      ){

    return Card(

      elevation:3,

      shape:
      RoundedRectangleBorder(

        borderRadius:
        BorderRadius.circular(18),

      ),

      child: ListTile(

        leading:
        Icon(

          icon,

          color:
          Colors.deepPurple,

          size:30,

        ),


        title:
        Text(

          title,

          style:
          const TextStyle(

            fontSize:18,

            fontWeight:
            FontWeight.bold,

          ),

        ),


        trailing:
        const Icon(
            Icons.arrow_forward_ios
        ),


        onTap:action,


      ),

    );

  }







  @override
  Widget build(BuildContext context) {


    final user =
    FirebaseAuth.instance.currentUser;



    return Scaffold(


      appBar:
      AppBar(

        title:
        const Text(
            "RewardHub"
        ),

        centerTitle:true,


        actions:[

          IconButton(

              onPressed:loadData,

              icon:
              const Icon(
                  Icons.refresh
              )

          )

        ],


      ),




      body:

      RefreshIndicator(


        onRefresh:loadData,


        child:

        ListView(

          padding:
          const EdgeInsets.all(20),


          children:[



            FadeTransition(

              opacity:
              animationController,


              child:
              Container(

                padding:
                const EdgeInsets.all(25),


                decoration:
                BoxDecoration(


                  gradient:
                  const LinearGradient(

                    colors:[

                      Colors.deepPurple,

                      Colors.blue,

                    ],

                  ),


                  borderRadius:
                  BorderRadius.circular(25),


                ),


                child:
                Column(

                  crossAxisAlignment:
                  CrossAxisAlignment.start,


                  children:[


                    Text(

                      "Welcome ${user?.email ?? ''} 👋",

                      style:
                      const TextStyle(

                        color:Colors.white,

                        fontSize:20,

                        fontWeight:
                        FontWeight.bold,

                      ),

                    ),



                    const SizedBox(height:20),



                    Text(

                      "$points Points ⭐",

                      style:
                      const TextStyle(

                        color:Colors.white,

                        fontSize:36,

                        fontWeight:
                        FontWeight.bold,

                      ),

                    ),




                    const SizedBox(height:10),



                    Text(

                      "Level: $level",

                      style:
                      const TextStyle(

                        color:Colors.white,

                        fontSize:20,

                      ),

                    ),




                    const SizedBox(height:15),


Text(
  "Level: $level",
  style: const TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
  ),
),

const SizedBox(height: 15),
                    LinearProgressIndicator(

                      value:progress,

                      minHeight:12,

                      borderRadius:
                      BorderRadius.circular(20),

                    ),



                  ],

                ),


              ),


            ),





            const SizedBox(height:25),





            Row(

              children:[


                statCard(

                  Icons.task_alt,

                  Colors.green,

                  "$completedTasks",

                  "Tasks",

                ),



                const SizedBox(width:15),



                statCard(

                  Icons.local_fire_department,

                  Colors.orange,

                  "7",

                  "Streak",

                ),



              ],

            ),





            const SizedBox(height:25),




            menuItem(

              "Tasks",

              Icons.task,

                  (){

                Navigator.push(

                    context,

                    MaterialPageRoute(

                        builder:
                            (_)=>
                        const TasksScreen()

                    )

                ).then((_)=>
                    loadData()
                );


              },

            ),




            menuItem(

              "Rewards",

              Icons.card_giftcard,

                  (){

                Navigator.push(

                    context,

                    MaterialPageRoute(

                        builder:
                            (_)=>
                        const RewardsScreen()

                    )

                );

              },

            ),




            menuItem(

              "Reward History",

              Icons.history,

                  (){

                Navigator.push(

                    context,

                    MaterialPageRoute(

                        builder:
                            (_)=>
                        const HistoryScreen()

                    )

                );

              },

            ),




            menuItem(

              "Profile",

              Icons.person,

                  (){

                Navigator.push(

                    context,

                    MaterialPageRoute(

                        builder:
                            (_)=>
                        const ProfileScreen()

                    )

                );

              },

            ),



          ],


        ),

      ),

    );

  }


}