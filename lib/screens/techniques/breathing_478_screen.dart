import 'dart:async';
import 'package:flutter/material.dart';

class Breathing478Screen extends StatefulWidget {
  const Breathing478Screen({super.key});

  @override
  State<Breathing478Screen> createState() => _Breathing478ScreenState();
}

class _Breathing478ScreenState extends State<Breathing478Screen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  final phases = [
    ('Wdech', 4),
    ('Wstrzymaj', 7),
    ('Wydech', 8),
  ];

  int currentPhase = 0;
  int cycles = 0;
  int totalCycles = 3;
  int remainingTime = 0;
  Timer? _timer;
  bool sessionFinished = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );

    _animation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOutCubic,
      ),
    );

    startPhase();
  }

  void startPhase() {
    final (_, duration) = phases[currentPhase];
    remainingTime = duration;

    final label = phases[currentPhase].$1;

    if (label == 'Wdech' || label == 'Wydech') {
      _controller.repeat(reverse: true);
    } else {
      _controller.stop();
    }

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (remainingTime <= 1) {
        t.cancel();
        nextPhase();
      } else {
        setState(() => remainingTime--);
      }
    });

    setState(() {});
  }

  void nextPhase() {
    if (currentPhase < phases.length - 1) {
      currentPhase++;
    } else {
      cycles++;
      if (cycles >= totalCycles) {
        endSession();
        return;
      }
      currentPhase = 0;
    }

    startPhase();
  }

  void endSession() {
    _controller.stop();
    _timer?.cancel();

    setState(() {
      sessionFinished = true;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final (label, _) = phases[currentPhase];
    if (sessionFinished) {
  return Scaffold(
    appBar: AppBar(title: const Text('Oddech 4–7–8')),
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.check_circle,
              color: Colors.green,
              size: 96,
            ),
            const SizedBox(height: 24),
            const Text(
              'Sesja zakończona',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            const Text(
              'Świetna robota!\nMożesz wrócić do pracy z większym spokojem.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Powrót'),
            ),
          ],
        ),
      ),
    ),
  );
}
    return Scaffold(
      appBar: AppBar(title: const Text('Oddech 4–7–8')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ScaleTransition(
              scale: _animation,
              child: Container(
                width: 140,
                height: 140,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.tealAccent,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              label,
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('$remainingTime s'),
            const SizedBox(height: 20),
            Text('Cykl: ${cycles + 1 > totalCycles ? totalCycles : cycles + 1} / $totalCycles'),
          ],
        ),
      ),
    );
  }
}