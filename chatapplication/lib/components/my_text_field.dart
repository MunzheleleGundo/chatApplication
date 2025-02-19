import 'package:flutter/material.dart';
class MyTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;//give user a hint
  final bool obscureText;//hide text
  const MyTextField({super.key,required this.controller,
                                required this.hintText ,
                                required this.obscureText});//parameters

  @override
  Widget build(BuildContext context) {
    return TextField(//return widget text field
      /*controller => is an object that manages the state and behavior of a widget, typically a form/ text field
      1. Manages state: stores and update the state of a widget such as the text in the text field or the selected value in a dropped down
      2. Hanndles events : Respond to the user interactions like typing or tapping
      3. validate input: check user inputs for errors pr validity
      */
      controller: controller,// create a controller
      obscureText: obscureText,// create an obsecure text
      decoration: InputDecoration(//decorate user's input
        enabledBorder: OutlineInputBorder(// create borders
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
    borderSide: BorderSide(color: Colors.white),
        ),
        fillColor: Colors.grey[200],
        filled: true,//fill in the text field
        hintText: hintText,//text hit
        hintStyle: const TextStyle(color: Colors.grey),
      ),
    );
  }
}
