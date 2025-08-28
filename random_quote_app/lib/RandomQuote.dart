import 'dart:math';
import 'package:flutter/material.dart';

class RandomQuotePage extends StatefulWidget {
  @override
  _RandomQuotePageState createState() => _RandomQuotePageState();
}

class _RandomQuotePageState extends State<RandomQuotePage> {
  final List<Map<String, String>> quotes = [
    {
      "quote":
          "The best way to get started is to quit talking and begin doing.",
      "author": "Walt Disney",
    },
    {
      "quote": "Don’t let yesterday take up too much of today.",
      "author": "Will Rogers",
    },
    {
      "quote":
          "It’s not whether you get knocked down, it’s whether you get up.",
      "author": "Vince Lombardi",
    },
    {
      "quote":
          "If you are working on something exciting, it will keep you motivated.",
      "author": "Steve Jobs",
    },
  ];

  String currentQuote = "";
  String currentAuthor = "";

  @override
  void initState() {
    super.initState();
    _getRandomQuote();
  }

  void _getRandomQuote() {
    final random = Random();
    final selected = quotes[random.nextInt(quotes.length)];
    setState(() {
      currentQuote = selected["quote"]!;
      currentAuthor = selected["author"]!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text("Random Quote Generator"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.format_quote, size: 50, color: Colors.grey[600]),
            SizedBox(height: 20),
            Text(
              currentQuote,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontStyle: FontStyle.italic,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 15),
            Text(
              "-$currentAuthor",
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: _getRandomQuote,
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                backgroundColor: Colors.green,
              ),
              child: Text(
                "New Quote",
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
