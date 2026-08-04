import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../models/history_model.dart';
import '../services/history_service.dart';


class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});


  String formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year}  "
        "${date.hour}:${date.minute.toString().padLeft(2, '0')}";
  }



  Future<void> deleteAll(BuildContext context) async {

    await HistoryService().clearHistory();


    if (context.mounted) {

      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(
          content: Text(
            "History cleared",
          ),
        ),

      );

    }

  }



  @override
  Widget build(BuildContext context) {


    final uid =
        FirebaseAuth.instance.currentUser?.uid;



    if (uid == null) {

      return const Center(
        child: Text(
          "No user",
        ),
      );

    }



    return Scaffold(


      appBar: AppBar(

        title: const Text(
          "History",
        ),


        centerTitle: true,


        actions: [

          IconButton(

            icon: const Icon(
              Icons.delete_forever,
              color: Colors.red,
            ),


            onPressed: () async {


              final confirm =
                  await showDialog<bool>(

                    context: context,

                    builder: (context) {

                      return AlertDialog(

                        title:
                        const Text(
                          "Delete All",
                        ),


                        content:
                        const Text(
                          "Delete all history items?",
                        ),


                        actions: [

                          TextButton(

                            onPressed: () =>
                                Navigator.pop(
                                  context,
                                  false,
                                ),

                            child:
                            const Text(
                              "Cancel",
                            ),

                          ),



                          TextButton(

                            onPressed: () =>
                                Navigator.pop(
                                  context,
                                  true,
                                ),

                            child:
                            const Text(
                              "Delete",
                              style:
                              TextStyle(
                                color:
                                Colors.red,
                              ),
                            ),

                          ),

                        ],

                      );

                    },

                  );



              if (confirm == true) {

                await deleteAll(context);

              }


            },

          ),

        ],

      ),




      body: StreamBuilder<List<HistoryModel>>(


        stream:
        HistoryService().getHistory(),



        builder:
            (context, snapshot) {



          if (snapshot.connectionState ==
              ConnectionState.waiting) {


            return const Center(

              child:
              CircularProgressIndicator(),

            );

          }



          if (!snapshot.hasData ||
              snapshot.data!.isEmpty) {


            return const Center(

              child:
              Text(

                "No history yet 🎁",

                style:
                TextStyle(
                  fontSize:20,
                ),

              ),

            );

          }



          final items =
              snapshot.data!;



          return ListView.builder(


            padding:
            const EdgeInsets.all(16),



            itemCount:
            items.length,



            itemBuilder:
                (context,index) {



              final item =
              items[index];



              return Card(


                elevation:3,


                margin:
                const EdgeInsets.only(
                  bottom:12,
                ),



                child:
                ListTile(


                  leading:
                  const CircleAvatar(

                    child:
                    Icon(
                      Icons.card_giftcard,
                    ),

                  ),



                  title:
                  Text(

                    item.title,

                    style:
                    const TextStyle(

                      fontWeight:
                      FontWeight.bold,

                    ),

                  ),



                  subtitle:
                  Text(

                    "${item.points} Points\n"
                        "Completed • "
                        "${formatDate(item.date)}",

                  ),



                ),

              );


            },


          );


        },


      ),


    );

  }

}