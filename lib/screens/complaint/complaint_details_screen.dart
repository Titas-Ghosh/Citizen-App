import 'package:flutter/material.dart';

class ComplaintDetailsScreen extends StatelessWidget {
  const ComplaintDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Complaint Details')),
      body: const Center(
        child: Text('Complaint Details will be shown here.'),
      ),
    );
  }
}
