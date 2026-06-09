import 'dart:async';
import 'package:flutter/material.dart';
import '../../models/stretch_exercise.dart';

class StretchScreen extends StatefulWidget {
  const StretchScreen({super.key});

  @override
  State<StretchScreen> createState() => _StretchScreenState();
}

class _StretchScreenState extends State<StretchScreen> {
  int currentIndex = 0;
  int remainingTime = 0;
  Timer? _timer;
  bool sessionFinished = false;

  @override
  void initState() {
    super.initState();
    startExercise();
  }

  void startExercise() {
    final exercise = stretchExercises[currentIndex];

    setState(() {
      remainingTime = exercise.duration;
    });

    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingTime <= 1) {
        timer.cancel();
        nextExercise();
      } else {
        setState(() {
          remainingTime--;
        });
      }
    });
  }

  void nextExercise() {
    if (currentIndex < stretchExercises.length - 1) {
      setState(() {
        currentIndex++;
      });

      startExercise();
    } else {
      finishSession();
    }
  }

  void finishSession() {
    _timer?.cancel();

    setState(() {
      sessionFinished = true;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (sessionFinished) {
      return Scaffold(
        appBar: AppBar(title: const Text('Stretching')),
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
                  'Stretching zakończony',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Świetna robota!\nTwoje mięśnie odpoczęły.',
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

    final exercise = stretchExercises[currentIndex];

    return Scaffold(
      appBar: AppBar(title: const Text('Stretching karku')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.accessibility_new,
              size: 96,
              color: Colors.teal,
            ),
            const SizedBox(height: 32),

            Text(
              exercise.title,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 16),

            Text(
              exercise.description,
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 40),

            Text(
              '$remainingTime s',
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            LinearProgressIndicator(
              value: (currentIndex + 1) / stretchExercises.length,
            ),

            const SizedBox(height: 12),

            Text(
              'Ćwiczenie ${currentIndex + 1} / ${stretchExercises.length}',
              style: const TextStyle(fontSize: 14),
            ),

            const SizedBox(height: 32),

            OutlinedButton(
              onPressed: nextExercise,
              child: const Text('Dalej'),
            ),
          ],
        ),
      ),
    );
  }
}