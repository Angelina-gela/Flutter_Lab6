import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final VoidCallback onPressed;

  const MyButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white, // Цвет текста кнопки
      ),
      child: const Text(
        'Новая цитата',
        style: TextStyle(fontSize: 20, color: Colors.white), // Принудительно белый
      ),
    );
  }
}