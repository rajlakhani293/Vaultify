import 'package:flutter/material.dart';

class ChatDetailScreen extends StatelessWidget {
  const ChatDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map?;
    final title = args?['title'] ?? 'Chat Detail';

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text(
          'You are viewing: $title',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}

