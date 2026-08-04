import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../services/points_service.dart';
import '../services/tasks_service.dart';



class ProfileScreen extends StatefulWidget {

  const ProfileScreen({super.key});


  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();

}





class _ProfileScreenState extends State<ProfileScreen> {


  String? uid;

  int points = 0;

  int tasks = 0;



  @override
  void initState(){

    super.initState();

    uid =
    FirebaseAuth.instance.currentUser?.uid;

    loadData();

  }






  Future<void> loadData() async{


    if(uid == null)return;


    final p =
    await PointsService.getPoints(uid!);


    final t =
    await TasksService.getCompletedTasks(uid!);



    if(!mounted)return;


    setState((){

      points = p;

      tasks = t.length;

    });


  }






  String getLevel(){


    if(points >= 500){

      return "Platinum 🏆";

    }


    if(points >=250){

      return "Gold 🥇";

    }


    if(points >=100){

      return "Silver 🥈";

    }


    return "Bronze 🥉";

  }






  double getProgress(){


    if(points >=500){

      return 1;

    }


    if(points >=250){

      return points / 500;

    }


    if(points >=100){

      return points / 250;

    }


    return points / 100;


  }








  Widget achievement(
      IconData icon,
      String title,
      String subtitle,
      ){

    return Card(

      child: ListTile(

        leading:

        CircleAvatar(

          child:
          Icon(icon),

        ),


        title:
        Text(
          title,
          style:
          const TextStyle(
            fontWeight:
            FontWeight.bold,
          ),
        ),


        subtitle:
        Text(subtitle),


      ),

    );

  }









  @override
  Widget build(BuildContext context){


    final user =
    FirebaseAuth.instance.currentUser;



    return Scaffold(


      appBar:

      AppBar(

        title:
        const Text(
          "Profile",
        ),

        centerTitle:true,

      ),





      body:

      RefreshIndicator(


        onRefresh: loadData,


        child:

        ListView(

          padding:
          const EdgeInsets.all(20),


          children:[





            Center(

              child:

              CircleAvatar(

                radius:60,

                backgroundColor:
                Colors.blue.shade100,


                child:

                const Icon(

                  Icons.person,

                  size:70,

                ),

              ),

            ),





            const SizedBox(height:20),





            Center(

              child:

              Text(

                user?.email ??
                    "User",


                style:

                const TextStyle(

                  fontSize:22,

                  fontWeight:
                  FontWeight.bold,

                ),

              ),

            ),






            const SizedBox(height:25),





            Card(


              elevation:5,


              child:

              Padding(


                padding:
                const EdgeInsets.all(25),



                child:

                Column(

                  children:[


                    Text(

                      getLevel(),

                      style:

                      const TextStyle(

                        fontSize:30,

                        fontWeight:
                        FontWeight.bold,

                      ),

                    ),



                    const SizedBox(height:20),




                    LinearProgressIndicator(

                      value:
                      getProgress(),

                      minHeight:12,

                    ),




                    const SizedBox(height:15),




                    Text(

                      "$points Points ⭐",

                      style:

                      const TextStyle(

                        fontSize:25,

                      ),

                    ),



                  ],

                ),


              ),

            ),






            const SizedBox(height:20),





            Card(

              child:

              ListTile(

                leading:

                const Icon(
                  Icons.task_alt,
                  color:Colors.green,
                ),


                title:

                const Text(
                  "Completed Tasks",
                ),


                trailing:

                Text(

                  "$tasks",

                  style:

                  const TextStyle(

                    fontSize:22,

                    fontWeight:
                    FontWeight.bold,

                  ),

                ),

              ),

            ),






            const SizedBox(height:25),





            const Text(

              "Achievements 🏆",

              style:

              TextStyle(

                fontSize:24,

                fontWeight:
                FontWeight.bold,

              ),

            ),





            achievement(

                Icons.star,

                "Point Collector",

                "Earned 100+ points"

            ),





            achievement(

                Icons.task_alt,

                "Task Master",

                "Completed tasks"

            ),





            achievement(

                Icons.local_fire_department,

                "Streak Hero",

                "Daily activity"

            ),






            const SizedBox(height:25),





            ElevatedButton.icon(


              icon:

              const Icon(
                Icons.logout,
              ),


              label:

              const Text(
                "Logout",
              ),



              onPressed:() async{


                await FirebaseAuth.instance
                    .signOut();



                if(!mounted)return;



                Navigator.pop(context);



              },


            ),




          ],


        ),


      ),


    );


  }


}