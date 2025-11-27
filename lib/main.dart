import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const NonsenseApp());
}

class NonsenseApp extends StatelessWidget {
  const NonsenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: NonsenseHomePage());
  }
}

class NonsenseHomePage extends StatefulWidget {
  const NonsenseHomePage({super.key});

  @override
  _NonsenseHomePageState createState() => _NonsenseHomePageState();
}

class _NonsenseHomePageState extends State<NonsenseHomePage> {
  final random = Random();
  Color _color = Colors.blue;
  String _message = "Tap the button!";

  void _generateRandomNonsense() {
    setState(() {
      _color = Color.fromRGBO(
        random.nextInt(256),
        random.nextInt(256),
        random.nextInt(256),
        1.0,
      );
      _message = _getRandomMessage();
    });
  }

  String _getRandomMessage() {
    const messages = [
      "Bananas are purple.",
      "A giraffe just texted me.",
      "I have 7 feet today.",
      "What if clouds were made of spaghetti?",
      "I once saw a potato juggle.",
      "Lemons can read your mind.",
    ];
    return messages[random.nextInt(messages.length)];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nonsense App'),
        backgroundColor: _color,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _message,
              style: TextStyle(
                fontSize: 24,
                color: _color,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _generateRandomNonsense,
              child: const Text("Generate More Nonsense"),
            ),
          ],
        ),
      ),
    );
  }
}
