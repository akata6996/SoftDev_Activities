
import 'package:flutter/material.dart';

void main() {
  runApp(const Activity4App());
}

class Activity4App extends StatelessWidget {
  const Activity4App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Activity 4 - Image and Icons',
      debugShowCheckedModeBanner: false,
      home: const ImageIconPage(),
    );
  }
}

class ImageIconPage extends StatelessWidget {
  const ImageIconPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Activity 4: Image and Icons'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Local Image
            const Text(
              'Local Image',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Image.asset(
              'C:\Users\Kurt_Arellano\Desktop\midterm_act\activity4\assets\test.png',
              width: 120,
              height: 120,
            ),

            const SizedBox(height: 30),

            // Network Image
            const Text(
              'Network Image',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Image.network(
              'https://www.bu.edu/files/2024/12/Screenshot-2024-12-13-at-12.42.40%E2%80%AFPM.png',
              width: 120,
              height: 120,
            ),

            const SizedBox(height: 30),

            // Row with Icons
            const Text(
              'Icons Example',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.favorite, color: Colors.red, size: 40),
                SizedBox(width: 20),
                Icon(Icons.star, color: Colors.amber, size: 40),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
