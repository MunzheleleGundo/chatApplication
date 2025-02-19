
import 'package:chatapplication/model/message.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class ChatService extends ChangeNotifier{
  //get instance of auth and fire store
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  //send message
  Future<void> sendMessage(String receiverId, String message) async{
    //get current user info
    final String currentUserId = firebaseAuth.currentUser!.uid;
    final String currentUserEmail = firebaseAuth.currentUser!.email.toString();
    final Timestamp timestamp = Timestamp.now();

    //create new message
    Message newMessage = Message(
        senderId: currentUserId,
        senderEmail: currentUserEmail,
        receiverId: receiverId,
        timestamp: timestamp,
        message: message
    );
    //construct chat room id from current user id and receiver id(sorted to ensure uniqueness)
    List<String> ids = [currentUserId, receiverId];
    ids.sort();// sort the ids (this ensures the chat room id is always the same for any pay
    String chatRoomId = ids.join("_");//combine the ids into a single string to use as a chatroom
    //add new message to database
    await firestore.collection('chat_rooms').doc(chatRoomId).collection('messages').add(newMessage.toMap());
  }

// get message
 Stream<QuerySnapshot> getMessages(String userId,String otherUserId){
    // construct chat room id from user ids(sorted to ensure it matches the id used when sending
   List<String> ids = [userId,otherUserId];
   ids.sort();
   String chatRoomId = ids.join('_');
   return firestore
       .collection('chat_rooms')
       .doc(chatRoomId)
       .collection('messages')
       .orderBy('timestamp',descending: false)
       .snapshots();

}
}