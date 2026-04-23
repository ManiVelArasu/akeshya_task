import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:noorva/chat_screen/widget/character.dart';
import 'package:noorva/chat_screen/widget/chat_bubble.dart';
import 'package:noorva/chat_screen/widget/input_bar.dart';
import 'package:noorva/chat_screen/widget/priority_card.dart';
import 'package:noorva/chat_screen/widget/top_bar.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController controller = TextEditingController();
  final List<Map<String, dynamic>> messages = [];

  void sendMessage({String? image}) {
    if (controller.text.trim().isEmpty && image == null) return;

    setState(() {
      messages.add({"text": controller.text, "isUser": true, "image": image});
    });

    controller.clear();

    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        messages.add({"text": "Got it", "isUser": false});
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),

      body: SafeArea(
        child: Stack(
          children: [
            const TopBar(),
            const CharacterWidget(),
            if (messages.isNotEmpty) _buildMessages(),



            if (messages.isEmpty) const PriorityCard(),

            InputBar(
              controller: controller,
              onSend: sendMessage,
              onImagePick: pickImage,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessages() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 80, 16, 100),
      child: ListView.builder(
        itemCount: messages.length,
        itemBuilder: (context, index) {
          final msg = messages[index];

          return Align(
            alignment: msg["isUser"]
                ? Alignment.centerRight
                : Alignment.centerLeft,
            child: messageBubble(msg),
          );
        },
      ),
    );
  }

  final ImagePicker picker = ImagePicker();

  Future<void> pickImage() async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      sendMessage(image: image.path);
    }
  }
}
