

import 'package:flutter/material.dart';
import 'model.dart';

class DetailsPage extends StatelessWidget {
  final User user;

  const DetailsPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(user.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("ID: ${user.id}", style:  TextStyle(fontSize: 25,fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text("Name: ${user.name}", style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 8),
            Text("Phone: ${user.phone}", style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 8),
            Text("Email: ${user.email}", style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 8),
            Text(
              "Address: ${user.address}",
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 8),
            Text(
              "Website: ${user.website}",
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 8),
            Text(
              "Company: ${user.company}",
              style: const TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
