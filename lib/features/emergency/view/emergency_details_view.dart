import 'package:flutter/material.dart';

class EmergencyDetailsView extends StatelessWidget {
  const EmergencyDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('تفاصيل الطوارئ'),
      ),
      body: const Center(
        child: Text(
          'تفاصيل الطلب',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
