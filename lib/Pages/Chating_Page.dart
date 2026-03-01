import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:regiseration_app/Constants/Constants.dart';

import '../Models/Models_Messages.dart';
import '../Widgets/Chatting_Bubels_Widgets.dart';

class ChattingPage extends StatefulWidget {
  ChattingPage({super.key});
  static const String id = '/chatting';

  @override
  State<ChattingPage> createState() => _ChattingPageState();
}

class _ChattingPageState extends State<ChattingPage> {
  FirebaseFirestore firestore = FirebaseFirestore.instance;

  CollectionReference messages = FirebaseFirestore.instance.collection(
    kMessagesCollection,
  );

  TextEditingController controller = TextEditingController();

  final _controller = ScrollController();

  @override
  Widget build(BuildContext context) {
    var email = ModalRoute.of(context)!.settings.arguments;

    return StreamBuilder<QuerySnapshot>(
      stream: messages.orderBy('date' , descending: true).snapshots(),
      builder: (context, snapshot) {

        if (snapshot.hasData) {
          List<Messages> messagesList = [];
          for (int i = 0; i < snapshot.data!.docs.length; i++) {
            messagesList.add(Messages.fromJson(snapshot.data!.docs[i].data()));
          }
          return Scaffold(

            // backgroundColor: Colors.white,
            appBar: AppBar(
              title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(kLogoIcon, width: 30, height: 30),
                  SizedBox(width: 10),
                  Text(
                    'Chatting',
                    style: TextStyle(color: Colors.indigoAccent),
                  ),
                ],
              ),
              centerTitle: true,
              backgroundColor: Colors.black54,
              automaticallyImplyLeading: false,
            ),

            body: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: messagesList.length,
                    controller: _controller,
                    reverse: true,
                    itemBuilder: (context, index) {
                      return messagesList[index].id == email
                          ? ChattingBubelsWidgets(
                              message: '${messagesList[index].message}',
                              timeMessage:
                                  '${messagesList[index].date.hour}:${messagesList[index].date.minute}',
                              isSender: true,
                            )
                          : ChattingBubelsWidgets(
                              message: '${messagesList[index].message}',
                              timeMessage:
                                  '${messagesList[index].date.hour}:${messagesList[index].date.minute}',
                              isSender: false,
                            );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: controller,
                    onSubmitted: (data) {
                      messages.add({
                        'id': email,
                        kMessagesText: data,
                        'date': DateTime.now(),
                      });
                      controller.clear();
                      _controller.animateTo(
                        0,
                        duration: Duration(milliseconds: 300),
                        curve: Curves.easeIn,
                      );
                    },
                    decoration: InputDecoration(
                      hintText: 'Type a message',
                      filled: true,
                      fillColor: Colors.black,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      suffixIcon: Icon(Icons.send, color: Colors.blue),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blue, width: 2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.blue),
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        } else {
          return Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
