import 'package:chatapplication/components/chat_bubble.dart';
import 'package:chatapplication/components/my_text_field.dart';
import 'package:chatapplication/services/chat/chat_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class ChatPage extends StatefulWidget {
  final String userEmail;
  final String receiverUserId;
  const ChatPage({super.key , required this.userEmail,required this.receiverUserId});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController messageController = TextEditingController();
  final ChatService chatService = ChatService();
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  void sendMessage() async{
    //send message if the message controller is not empty
    if(messageController.text.isNotEmpty){
      await chatService.sendMessage(widget.receiverUserId, messageController.text);

      //clear the controller sfter sending the message
      messageController.clear();
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.receiverUserId),
      backgroundColor: Colors.cyan,),
      body: Column(
        children: [
          //messages
          Expanded(child: buildMessageList()
          ),
          buildMessageInput(),
          const SizedBox(height: 25,),
        ],
      ),
    );

  }
  //build message List
  Widget buildMessageList(){
    return StreamBuilder(stream: chatService.getMessages(widget.receiverUserId, firebaseAuth.currentUser!.uid),
        builder: (context,snapshot){
      if(snapshot.hasError){
        return Text('Error' + snapshot.error.toString());
      }
      if(snapshot.connectionState == ConnectionState.waiting){
        return const Text('Loading');
      }
      return ListView(
        children: snapshot.data!.docs.map((document) => buildMessageItem(document)).toList(),
      );
        }
    );
  }
  //build message iteam
Widget buildMessageItem(DocumentSnapshot document){
    Map<String,dynamic> data = document.data() as Map<String,dynamic>;

    //align the message to see the  right if sender is the current user, otherwise to the left
  var alignment =(data['senderId']== firebaseAuth.currentUser!.uid)?
  Alignment.centerRight : Alignment.centerLeft;

  return Container(
    alignment: alignment,
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: (data['senderId']== firebaseAuth.currentUser!.uid)
            ?CrossAxisAlignment.end
            :CrossAxisAlignment.start,
        mainAxisAlignment: (data['senderId'] == firebaseAuth.currentUser!.uid)
            ? MainAxisAlignment.end
            :MainAxisAlignment.start,
        children: [
          Text(data['senderEmail']),
          //Text(data['message']),
          const SizedBox(height: 5,),
          ChatBubble(message:data['message'] ),
        ],
      ),
    ),
  );
}
  //build mmessage input
  Widget buildMessageInput(){
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: Row(
        children: [
          //textfield
          Expanded(child: MyTextField(
            controller: messageController,
            hintText: 'Enter Message',
            obscureText: false,
          ),
          ),

          //send button
          IconButton(onPressed: sendMessage, icon:const Icon(Icons.arrow_upward,
          size: 40,),
          ),
        ],

      ),
    );
  }
}
