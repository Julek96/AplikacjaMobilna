import 'package:flutter/material.dart';
import 'timer_screen.dart';
import 'mode_selection_screen.dart';
import 'relax_selection_screen.dart';
import '../services/prefs_service.dart';
import '../models/work_mode.dart';

class StartScreen extends StatefulWidget {
  const StartScreen({super.key});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  WorkMode? _lastMode;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadLastMode();
  }

  Future<void> _loadLastMode() async {
    final mode = await PrefsService().loadLastWorkMode();
    if (!mounted) return;
    setState(() {
      _lastMode = mode;
      _loading = false;
    });
  }

  void _startWith(WorkMode? mode) {
    final focus = mode?.focusMinutes ?? 25;
    final brk = mode?.breakMinutes ?? 5;
    final name = mode?.name;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TimerScreen(
          focusMinutes: focus,
          breakMinutes: brk,
          modeName: name,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color.primaryContainer, color.surface],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(),
              const Icon(Icons.self_improvement, size: 84),
              const SizedBox(height: 12),
              Text('MindFlow Work',
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 6),
              const Text(
                'Skupienie i regeneracja w rytmie Twojej pracy',
                textAlign: TextAlign.center,
              ),
              const Spacer(),

              // Główne CTA: użyj ostatniego trybu, a jeśli brak — Pomodoro 25/5
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: Text(_loading
                      ? 'Ładowanie…'
                      : (_lastMode != null
                          ? 'Kontynuuj: ${_lastMode!.name} (${_lastMode!.focusMinutes}/${_lastMode!.breakMinutes} min)'
                          : 'Rozpocznij: Pomodoro (25/5)')),
                  onPressed: _loading ? null : () => _startWith(_lastMode),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Wybór trybu (zapisze się automatycznie w ModeSelectionScreen)
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  icon: const Text('🍅', style: TextStyle(fontSize: 18)),
                  label: const Text('Wybierz tryb pracy'),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ModeSelectionScreen()),
                  ).then((_) => _loadLastMode()), // po powrocie odśwież
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              const SizedBox(height: 8),

              TextButton.icon(
                icon: const Icon(Icons.spa_outlined),
                label: const Text('Techniki relaksu'),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RelaxSelectionScreen()),
                ),
              ),
              const SizedBox(height: 16),

              Text(
                _lastMode == null
                    ? 'Tip: wybierz tryb, a my zapamiętamy go na następny raz.'
                    : 'Zapamiętano ostatni tryb: ${_lastMode!.name}.',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: Colors.black54),
                textAlign: TextAlign.center,
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
