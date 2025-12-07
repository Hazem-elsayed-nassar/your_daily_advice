import 'dart:math';
import 'package:flutter/material.dart';
import 'quotes.dart';

class QuoteScreen extends StatefulWidget {
  const QuoteScreen({super.key});

  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen> {
  final Random _rng = Random();
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _index = _rng.nextInt(quotes.length);
  }

  void _nextQuote() {
    setState(() {
      int newIndex;
      do {
        newIndex = _rng.nextInt(quotes.length);
      } while (newIndex == _index);
      _index = newIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Quote q = quotes[_index];

    return Scaffold(
      backgroundColor: const Color(0xFF2F3A3C),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Daily Motivation",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              Icon(
                Icons.format_quote,
                size: 120,
                color: Colors.orange.shade400,
              ),

              const SizedBox(height: 30),

              Text(
                q.en,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  color: Color(0xFFD9DADB),
                  fontStyle: FontStyle.italic,
                ),
              ),

              const SizedBox(height: 15),

              Text(
                q.ar,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  color: Color(0xFFD9DADB),
                ),
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _nextQuote,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange.shade400,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text(
                    "Get New Quote",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}