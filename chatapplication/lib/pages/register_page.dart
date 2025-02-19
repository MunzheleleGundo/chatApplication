import 'package:chatapplication/services/auth/auth_services.dart';
import 'package:chatapplication/services/auth/auth_services.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../components/my_button.dart';
import '../components/my_text_field.dart';
import '../services/auth/auth_services.dart';

class RegisterPage extends StatefulWidget{
  final void Function()? onTap;
  const RegisterPage({super.key,required this.onTap});
  @override
  State<StatefulWidget> createState() =>RegisterPageState();
}
class RegisterPageState extends State<RegisterPage>{
  //textcontrollers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final ConfirmpasswordController = TextEditingController();
  //signup
   void signup() async{
  if(passwordController.text != ConfirmpasswordController.text){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Password do not match'),
    ),
    );
    return;
  }
  //get Auth service
     final authServices = Provider.of<AuthServices>(context, listen: false);
  try{
    await authServices.signUpWithEmailandPassword(
        emailController.text, passwordController.text);
  }catch (e){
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
                //Account Creation Message
                Text("Lets create an account for you!",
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
                //Confirm Password
                MyTextField(controller: ConfirmpasswordController, hintText: 'Password', obscureText: true),
                const SizedBox(height: 25),
                //sign in button
                MyButton(onTap: signup, text: 'Signup'),
                const SizedBox(height: 25),
                //not a member? register now
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [Text('Already a Member?'),
              SizedBox(width: 4,),
                      GestureDetector(
                        onTap:widget.onTap,
                        child: Text('Login Now',
                        style:TextStyle(
                            fontWeight: FontWeight.bold
                        )
                        ),
                      ),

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