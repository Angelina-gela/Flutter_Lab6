import 'package:flutter/material.dart';
import 'dart:math';
import 'quote_card.dart';
import 'my_button.dart';

class QuoteHomePage extends StatefulWidget {
  const QuoteHomePage({super.key});

  @override
  State<QuoteHomePage> createState() => _QuoteHomePageState();
}

class _QuoteHomePageState extends State<QuoteHomePage> {
  final List<Map<String, String>> quotes = [
    {
      'text': 'Единственный способ сделать выдающуюся работу — искренне любить то, что ты делаешь.',
      'image': 'assets/images/bg1.jpg',
    },
    {
      'text': 'Успех — это не окончательно, поражение — не фатально: значение имеет лишь мужество продолжать.',
      'image': 'assets/images/bg2.jpg',
    },
    {
      'text': 'Ваше время ограничено, не тратьте его, живя чужой жизнью.',
      'image': 'assets/images/bg3.jpg',
    },
  ];

  int currentIndex = 0;

  void changeQuote() {
    setState(() {
      currentIndex = Random().nextInt(quotes.length);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.deepPurple, Colors.blueAccent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            QuoteCard(
              quoteText: quotes[currentIndex]['text']!,
              imagePath: quotes[currentIndex]['image']!,
            ),
            const SizedBox(height: 30),
            MyButton(onPressed: changeQuote),
          ],
        ),
      ),
    );
  }
}