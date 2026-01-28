import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List <String> notifications = [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications '),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: const Center(
        child: Text(
          'No new notifications',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
