import 'package:chatapp/main.dart';
import 'package:chatapp/widgets/chat_messages.dart';
import 'package:chatapp/widgets/new_messages.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {

  // void setUpPushNotifications() async {
  //
  //   final fcm = FirebaseMessaging.instance;
  //
  //   await fcm.requestPermission();
  //
  //   fcm.subscribeToTopic('chat');
  //
  //   // final token = await fcm.getToken();
  //   // print(token);
  // }
  //
  // @override
  // void initState(){
  //   super.initState();
  //
  //   setUpPushNotifications();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter chat app'),
        actions: [
          IconButton(
              onPressed: (){
                FirebaseAuth.instance.signOut();
              },
              icon: Icon(
                Icons.exit_to_app,
                color: Theme.of(context).colorScheme.primary,
              )
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
              child: ChatMessages()
          ),

          NewMessages(),
        ],
      ),
    );
  }
}

// import 'package:chatapp/widgets/chat_messages.dart';
// import 'package:chatapp/widgets/new_messages.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
//
// class ChatScreen extends StatefulWidget {
//   const ChatScreen({super.key});
//
//   @override
//   State<ChatScreen> createState() => _ChatScreenState();
// }
//
// class _ChatScreenState extends State<ChatScreen> {
//   void _clearUserChatMessages() async {
//     try {
//       final user = FirebaseAuth.instance.currentUser!;
//       final chatCollection = FirebaseFirestore.instance.collection('chat');
//
//       // Query messages sent by the current user
//       final userMessages = await chatCollection.where('userID', isEqualTo: user.uid).get();
//
//       for (var doc in userMessages.docs) {
//         await chatCollection.doc(doc.id).delete();
//       }
//
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: const Text('Your messages have been cleared!'),
//           backgroundColor: Colors.green,
//         ),
//       );
//     } catch (error) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: const Text('Failed to clear your messages. Try again later.'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Flutter Chat App'),
//         actions: [
//           IconButton(
//             onPressed: _clearUserChatMessages,
//             icon: Icon(
//               Icons.delete,
//               color: Theme.of(context).colorScheme.primary,
//             ),
//             tooltip: 'Clear My Messages',
//           ),
//           IconButton(
//             onPressed: () {
//               FirebaseAuth.instance.signOut();
//             },
//             icon: Icon(
//               Icons.exit_to_app,
//               color: Theme.of(context).colorScheme.primary,
//             ),
//             tooltip: 'Logout',
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: ChatMessages(),
//           ),
//           NewMessages(),
//         ],
//       ),
//     );
//   }
// }

//
// import 'package:chatapp/widgets/chat_messages.dart';
// import 'package:chatapp/widgets/new_messages.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
//
// class ChatScreen extends StatefulWidget {
//   const ChatScreen({super.key});
//
//   @override
//   State<ChatScreen> createState() => _ChatScreenState();
// }
//
// class _ChatScreenState extends State<ChatScreen> {
//   Future<void> _clearChat() async {
//     final currentUserId = FirebaseAuth.instance.currentUser!.uid;
//
//     try {
//       // Query all messages visible to the current user
//       final messages = await FirebaseFirestore.instance
//           .collection('chat')
//           .where('userID', isEqualTo: currentUserId)
//           .get();
//
//       // Delete each message
//       for (var doc in messages.docs) {
//         await FirebaseFirestore.instance.collection('chat').doc(doc.id).delete();
//       }
//
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Chat cleared successfully!'),
//           backgroundColor: Colors.green,
//         ),
//       );
//     } catch (error) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Failed to clear chat: $error'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Flutter Chat App'),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.delete),
//             onPressed: _clearChat,
//           ),
//           IconButton(
//             icon: Icon(Icons.exit_to_app),
//             onPressed: () {
//               FirebaseAuth.instance.signOut();
//             },
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Expanded(child: ChatMessages()),
//           NewMessages(),
//         ],
//       ),
//     );
//   }
//
// }
