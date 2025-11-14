import 'package:flutter/material.dart';
import 'package:flutter_init/widgets/custom_app_bar.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Notificaciones',
        showBack: true,
      ),
      backgroundColor: Color(0xFFF8FAFC),
      body: const Center(
        child: Text(
          'Aquí van las notificaciones 📬',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
