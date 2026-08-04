import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/achievement_service.dart';


class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}


class _RegisterScreenState extends State<RegisterScreen> {

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final confirmPasswordController =
      TextEditingController();


  bool loading = false;

  bool hidePassword = true;

  bool hideConfirmPassword = true;



  Future<void> register() async {


    final email =
        emailController.text.trim();

    final password =
        passwordController.text.trim();

    final confirmPassword =
        confirmPasswordController.text.trim();



    if(email.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty){

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
          Text("Please fill all fields"),
        ),
      );

      return;
    }



    if(password != confirmPassword){

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
          Text("Passwords do not match"),
        ),
      );

      return;
    }



    if(password.length < 6){

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
          Text("Password must be 6 characters"),
        ),
      );

      return;
    }



    setState(() {
      loading = true;
    });



    try {


      final credential =
      await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: email,
        password: password,
      );



      final user =
          credential.user;



      if(user != null){


        await FirebaseFirestore.instance
            .collection("users")
            .doc(user.uid)
            .set({

          "email": user.email,

          "points": 0,

          "level": "Bronze 🥉",

          "completedTasks": [],

          "rewards": [],

          "createdAt":
          FieldValue.serverTimestamp(),

          "updatedAt":
          FieldValue.serverTimestamp(),

        });



        // إنشاء الإنجازات للمستخدم الجديد
        await AchievementService
            .initialize(user.uid);


      }



      if(!mounted) return;



      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content:
          Text("Account created successfully 🎉"),
        ),

      );



      Navigator.pop(context);



    }
    on FirebaseAuthException catch(e){


      if(!mounted) return;


      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content:
          Text(e.message ?? "Register failed"),
        ),

      );


    }
    catch(e){


      if(!mounted) return;


      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content:
          Text(e.toString()),
        ),

      );


    }
    finally{


      if(mounted){

        setState(() {
          loading = false;
        });

      }

    }

  }




  @override
  void dispose(){

    emailController.dispose();

    passwordController.dispose();

    confirmPasswordController.dispose();

    super.dispose();

  }




  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title:
        const Text("Create Account"),

        centerTitle:true,

      ),


      body:

      Padding(

        padding:
        const EdgeInsets.all(20),


        child:

        Column(

          mainAxisAlignment:
          MainAxisAlignment.center,


          children:[


            TextField(

              controller:
              emailController,

              decoration:
              const InputDecoration(

                labelText:"Email",

                prefixIcon:
                Icon(Icons.email),

              ),

            ),



            const SizedBox(height:20),



            TextField(

              controller:
              passwordController,

              obscureText:
              hidePassword,


              decoration:
              InputDecoration(

                labelText:"Password",

                prefixIcon:
                const Icon(Icons.lock),


                suffixIcon:
                IconButton(

                  icon:
                  Icon(

                    hidePassword
                        ? Icons.visibility_off
                        : Icons.visibility,

                  ),

                  onPressed:(){

                    setState(() {

                      hidePassword =
                      !hidePassword;

                    });

                  },

                ),

              ),

            ),



            const SizedBox(height:20),



            TextField(

              controller:
              confirmPasswordController,

              obscureText:
              hideConfirmPassword,


              decoration:
              InputDecoration(

                labelText:
                "Confirm Password",


                prefixIcon:
                const Icon(
                    Icons.lock_outline
                ),

              ),

            ),



            const SizedBox(height:30),



            SizedBox(

              width:
              double.infinity,


              height:
              55,


              child:

              ElevatedButton(

                onPressed:
                loading
                    ? null
                    : register,


                child:

                loading

                    ? const CircularProgressIndicator()

                    :

                const Text(
                    "Create Account"
                ),

              ),

            ),


          ],

        ),

      ),

    );

  }

}