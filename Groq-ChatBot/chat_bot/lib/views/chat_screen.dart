import 'package:chat_bot/components/chat_bubble.dart';
import 'package:chat_bot/viewmodels/chat_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  //text controller
  final _controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: Column(
            children: [
              //Top section --->Chat Messages
              Expanded(
                child: Consumer<ChatProvider>(
                  builder: (context, chatProvider, child) {
                    //if empty
                    if (chatProvider.messages.isEmpty) {
                      return Center(child: Text("Start a convo..."));
                    }

                    //chatMessages
                    return ListView.builder(
                      itemCount: chatProvider.messages.length,
                      itemBuilder: (context, index) {
                        //get each message
                        final message = chatProvider.messages[index];
                        return ChatBubble(message: message);
                      },
                    );
                  },
                ),
              ),

              Consumer<ChatProvider>(
                builder: (context, chatProvider, child) {
                  if (chatProvider.isLoading) {
                    return CircularProgressIndicator();
                  }
                  return SizedBox();
                },
              ),

              //User Input BOx
              Row(
                children: [
                  //Left--->Textbox
                  Expanded(child: TextField(controller: _controller)),

                  //Right---->send Button
                  IconButton(
                    onPressed: () {
                      if (!_controller.text.isEmpty) {
                        final chatProvider = context.read<ChatProvider>();
                        chatProvider.sendMessage(_controller.text);
                        _controller.clear();
                      }
                    },
                    icon: Icon(Icons.send),
                  ),
                ],
              ),

              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
