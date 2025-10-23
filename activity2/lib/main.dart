import 'package:flutter/material.dart';

void main() {
  runApp(const Activity2App());
}

class Activity2App extends StatelessWidget {
  const Activity2App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Activity 2 - Basic Widgets',
      home: const BasicWidgetsPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class BasicWidgetsPage extends StatelessWidget {
  const BasicWidgetsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Activity 2: Basic Widgets Practice'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Text widget for your name
            const Text(
              'Kurt Waldhime T. Arellano',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Text widget for your quote
            const Text(
              '"Success is the result of preparation and hard work."',
              style: TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic,
                color: Colors.black54,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            // Row with colored containers (demonstration)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Simple colored box using Container
                Container(
                  width: 100,
                  height: 100,
                  color: Colors.blueAccent,
                  child: const Center(
                    child: Text(
                      'Box 1',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Container(
                  width: 100,
                  height: 100,
                  color: Colors.greenAccent,
                  child: const Center(
                    child: Text(
                      'Box 2',
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
