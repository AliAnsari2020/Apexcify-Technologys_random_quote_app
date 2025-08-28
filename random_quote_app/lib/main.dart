import 'package:flutter/material.dart';
import 'package:random_quote_app/RandomQuote.dart';

void main() {
  runApp(RandomQuoteApp());
}

class RandomQuoteApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RandomQuotePage(),
    );
  }
}
