
import 'package:chatapplication/services/auth/auth_services.dart';
import 'package:flutter/material.dart';

import '../components/my_button.dart';
import '../components/my_text_field.dart';

import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget{
  final void Function()? onTap;
  const LoginPage({super.key,required this.onTap});
  @override
  State<StatefulWidget> createState() =>LoginPageState();
  }
class LoginPageState extends State<LoginPage>{
  //textcontrollers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  //sign in method

  Future<void> signIn() async {
    //get the auth services
    final authService = Provider.of<AuthServices>(context, listen: false);
    try{
      await authService.signInWithEmailandPassword (
          emailController.text, passwordController.text);
    } catch(e){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString(),),),);
    }
  }

  @override
  Widget build(BuildContext contex){
    return Scaffold(
      body:SafeArea(
     child: Padding(
       padding: const EdgeInsets.symmetric(horizontal: 25.0),

       child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 50),
            //logo
            Icon(
              Icons.message,
              size:100,
              color: Colors.cyan,

            ),
            const SizedBox(height: 50),
            //welcomeback message
            Text("Welcome Back you\'ve been missed",
            style: TextStyle(
              fontSize: 16,

            ),
            ),
            const SizedBox(height: 25),
            //email textfield
            MyTextField(controller: emailController, hintText: 'email', obscureText: false),
            const SizedBox(height: 10),
            //password textfield
            MyTextField(controller: passwordController, hintText: 'Password', obscureText: true),
            const SizedBox(height: 25),
            //sign in button
            MyButton(onTap: signIn, text: 'SignIn'),
            const SizedBox(height: 25),
            //not a member? register now
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                 const Text('Not a Member?'),
                 const SizedBox(width: 4),
                 GestureDetector(

                   onTap:widget.onTap,
                   child:const Text('RegisterNow',
               style:TextStyle(
                fontWeight: FontWeight.bold
              ),
                   ),
              )
              ],
            )
          ],
        ),
           ),
     ),
      ),
    );
  }
}