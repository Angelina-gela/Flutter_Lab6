import 'package:flutter/material.dart';
import 'quote_home_page.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: QuoteHomePage(),
      ),
    ),
  );
}