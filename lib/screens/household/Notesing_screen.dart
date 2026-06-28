import 'package:flutter/material.dart';

class NotesingScreen extends StatelessWidget {
  const NotesingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Recycling Ideas & Notes"),
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              "Save your creative recycling ideas here!",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: const [
                  ListTile(
                    leading: Icon(Icons.lightbulb, color: Colors.orange),
                    title: Text("Plastic Bottles"),
                    subtitle: Text("Use as vertical planters for home garden."),
                  ),
                  Divider(),
                  ListTile(
                    leading: Icon(Icons.lightbulb, color: Colors.orange),
                    title: Text("Old Newspapers"),
                    subtitle: Text("Convert into compost for plants."),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF1B5E20),
        onPressed: () {
          // Yahan aap naya note add karne ka dialog bana sakti hain
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}