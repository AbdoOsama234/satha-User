import 'package:flutter/material.dart';

class TrackingView extends StatelessWidget {
  const TrackingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: Center(child: Text("تتبع الطلب",style:TextStyle(color: Colors.red)),),
    );
  }
}
