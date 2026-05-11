import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const LunaraApp());
}

class LunaraApp extends StatelessWidget {
  const LunaraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lunara',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const HomeScreen(),
    );
  }
}

class Energy {
  final String name;
  final Color color;
  final List<String> messages;

  Energy({
    required this.name,
    required this.color,
    required this.messages,
  });
}

final List<Energy> energies = [
  Energy(
    name: 'Purple Energy',
    color: Colors.purpleAccent,
    messages: [
      'Your intuition is strong today. Trust your inner voice.',
      'A hidden feeling may become clear soon.',
      'Today is about mystery, dreams, and deep emotions.',
    ],
  ),
  Energy(
    name: 'Blue Energy',
    color: Colors.lightBlueAccent,
    messages: [
      'Calm energy surrounds you today. Take things slowly.',
      'Peace is coming after a confusing period.',
      'Your heart needs rest and balance today.',
    ],
  ),
  Energy(
    name: 'Pink Energy',
    color: Colors.pinkAccent,
    messages: [
      'Love energy is close to you today.',
      'Someone may be thinking about you.',
      'Be gentle with your emotions today.',
    ],
  ),
  Energy(
    name: 'Gold Energy',
    color: Colors.amberAccent,
    messages: [
      'Confidence is your strongest energy today.',
      'A lucky moment may appear when you least expect it.',
      'Today supports success, courage, and action.',
    ],
  ),
  Energy(
    name: 'Green Energy',
    color: Colors.greenAccent,
    messages: [
      'Growth energy is around you.',
      'It is time to heal and move forward.',
      'Balance is coming back into your life.',
    ],
  ),
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF090014),
              Color(0xFF1B0036),
              Color(0xFF32004F),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 60),
              const Text(
                'Lunara',
                style: TextStyle(
                  fontSize: 46,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Choose your energy',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white70,
                ),
              ),
              const Spacer(),
              Wrap(
                spacing: 22,
                runSpacing: 22,
                alignment: WrapAlignment.center,
                children: energies.map((energy) {
                  return GestureDetector(
                    onTap: () {
                      final randomMessage = energy.messages[
                          Random().nextInt(energy.messages.length)];

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ResultScreen(
                            energy: energy,
                            message: randomMessage,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      width: 105,
                      height: 105,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: energy.color.withOpacity(0.35),
                        boxShadow: [
                          BoxShadow(
                            color: energy.color.withOpacity(0.8),
                            blurRadius: 35,
                            spreadRadius: 8,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          energy.name.split(' ')[0],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const Spacer(),
              const Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Tap an energy orb and receive your message.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white54),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ResultScreen extends StatelessWidget {
  final Energy energy;
  final String message;

  const ResultScreen({
    super.key,
    required this.energy,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF090014),
              Color(0xFF1B0036),
              Color(0xFF32004F),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 30),
              Text(
                'Your energy today is',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                energy.name,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: energy.color,
                ),
              ),
              const SizedBox(height: 60),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: Colors.white24),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Main Message',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 23,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Advice',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Listen to yourself and move with calm confidence.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: energy.color,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Choose Again',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}