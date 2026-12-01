import 'package:flutter/material.dart';

class QuoteCard extends StatelessWidget {
  final String quoteText;
  final String imagePath;

  const QuoteCard({
    super.key,
    required this.quoteText,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      constraints: const BoxConstraints(minHeight: 250), // Карточка стала выше
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.6), // Затемнили картинку сильнее
            BlendMode.darken,
          ),
        ),
      ),
      child: Center(
        child: Text(
          quoteText,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white, // Белый текст
            shadows: [
              Shadow(
                blurRadius: 10.0,
                color: Colors.black,
                offset: Offset(2.0, 2.0),
              ),
            ],
          ),
        ),
      ),
    );
  }
}