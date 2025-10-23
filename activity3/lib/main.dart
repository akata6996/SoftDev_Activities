import 'package:flutter/material.dart';

void main() {
  runApp(const Activity3App());
}

class Activity3App extends StatelessWidget {
  const Activity3App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Activity 3 - Buttons and User Interaction',
      home: const ButtonInteractionPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ButtonInteractionPage extends StatefulWidget {
  const ButtonInteractionPage({super.key});

  @override
  State<ButtonInteractionPage> createState() => _ButtonInteractionPageState();
}

class _ButtonInteractionPageState extends State<ButtonInteractionPage> {
  String _displayText = 'Press a button below 👇';

  void _onElevatedPressed() {
    setState(() {
      _displayText = 'You pressed the ElevatedButton!';
    });
  }

  void _onTextButtonPressed() {
    setState(() {
      _displayText = 'You pressed the TextButton!';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Activity 3: Buttons & Interaction'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _displayText,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 40),

            // ElevatedButton
            ElevatedButton(
              onPressed: _onElevatedPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
              child: const Text(
                'Elevated Button',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),

            const SizedBox(height: 20),

            // TextButton
            TextButton(
              onPressed: _onTextButtonPressed,
              child: const Text(
                'Text Button',
                style: TextStyle(fontSize: 16, color: Colors.purple),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
