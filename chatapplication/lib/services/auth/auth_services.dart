import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

class AuthServices extends ChangeNotifier{
  //instance of auth
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  //instance of firestore
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  //sign in method
Future<UserCredential> signInWithEmailandPassword(String email,String password) async{
  try{
    //sign in
    UserCredential userCredential = await firebaseAuth.signInWithEmailAndPassword(
        email: email, password: password,
    );
    // add a new document for the user in users collection if it doesnt already exists
    firestore.collection('users').doc(userCredential.user!.uid).set({
      'uid' : userCredential.user!.uid,
      'email':email
    }, SetOptions(merge: true) );
    return userCredential;
  } //catch any errors
  on FirebaseAuthException catch(e){
    throw Exception(e.code);
  }
}
//create a new user method
  Future<UserCredential> signUpWithEmailandPassword(String email,String password) async {
  try{
    UserCredential userCredential = await firebaseAuth.createUserWithEmailAndPassword(
        email: email, password: password,);

    //after creating the user, create a new document for the user's collection
    firestore.collection('users').doc(userCredential.user!.uid).set({
      'uid' : userCredential.user!.uid,
      'email':email
    },);

    return userCredential;
  } on FirebaseAuthException catch (e){
    throw Exception(e.code);
  }
  }
//sign out method
Future<void> signOut() async{
  return await FirebaseAuth.instance.signOut();
}
}