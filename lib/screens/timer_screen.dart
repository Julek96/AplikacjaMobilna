import 'dart:async';
import 'package:flutter/material.dart';

enum SessionPhase { focus, breakTime, idle }

class TimerScreen extends StatefulWidget {
  const TimerScreen({super.key, this.focusMinutes = 25, this.breakMinutes = 5, this.modeName});

  final int focusMinutes;
  final int breakMinutes;
  final String? modeName;

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  SessionPhase phase = SessionPhase.idle;
  Timer? _ticker;
  int _remaining = 0; // sekundy
  int _completedFocusBlocks = 0;
  bool _isRunning = false;

  @override
  void initState() {
    super.initState();
    _setPhase(SessionPhase.idle);
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  void _setPhase(SessionPhase newPhase) {
    _ticker?.cancel();
    setState(() {
      phase = newPhase;
      _isRunning = false;
      _remaining = switch (newPhase) {
        SessionPhase.focus => widget.focusMinutes * 60,
        SessionPhase.breakTime => widget.breakMinutes * 60,
        SessionPhase.idle => 0,
      };
    });
  }

  void _start() {
    if (phase == SessionPhase.idle) {
      _setPhase(SessionPhase.focus);
    }
    if (_remaining <= 0) return;

    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      if (_remaining <= 1) {
        t.cancel();
        _onPhaseFinished();
      } else {
        setState(() => _remaining--);
      }
    });
    setState(() => _isRunning = true);
  }

  void _pause() {
    _ticker?.cancel();
    setState(() => _isRunning = false);
  }

  void _reset() {
    _ticker?.cancel();
    if (phase == SessionPhase.focus) {
      setState(() {
        _remaining = widget.focusMinutes * 60;
        _isRunning = false;
      });
    } else if (phase == SessionPhase.breakTime) {
      setState(() {
        _remaining = widget.breakMinutes * 60;
        _isRunning = false;
      });
    } else {
      setState(() {
        _remaining = 0;
        _isRunning = false;
      });
    }
  }

  void _skipBreak() {
    // Pomija przerwę i startuje nowy blok focus
    _setPhase(SessionPhase.focus);
    _start();
  }

  void _onPhaseFinished() {
    if (phase == SessionPhase.focus) {
      _completedFocusBlocks++;
      // Automatycznie przejdź do przerwy
      _setPhase(SessionPhase.breakTime);
      _start();
      _notify('Koniec bloku skupienia. Czas na przerwę 🌿');
    } else if (phase == SessionPhase.breakTime) {
      // Po przerwie wróć do idle (użytkownik decyduje czy startować kolejny blok)
      _setPhase(SessionPhase.idle);
      _notify('Przerwa zakończona. Gotowy na kolejny blok? 💪');
    }
  }

  void _notify(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  String _format(int secondsTotal) {
    final m = (secondsTotal ~/ 60).toString().padLeft(2, '0');
    final s = (secondsTotal % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final title = switch (phase) {
      SessionPhase.focus => 'Skupienie',
      SessionPhase.breakTime => 'Przerwa',
      SessionPhase.idle => 'Gotowy?',
    };

    final theme = Theme.of(context);
    final isBreak = phase == SessionPhase.breakTime;

    return Scaffold(
      appBar: AppBar(title: const Text('Sesja')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Text(title, style: theme.textTheme.headlineSmall),
            const SizedBox(height: 8),
            if (_completedFocusBlocks > 0)
              Text('Ukończone bloki: $_completedFocusBlocks',
                  style: theme.textTheme.bodyMedium),
            const Spacer(),
            // Wyświetlacz czasu
            Text(
              phase == SessionPhase.idle
                  ? _format(widget.focusMinutes * 60)
                  : _format(_remaining),
              style: theme.textTheme.displayMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 18),
            // Opis bieżącej fazy
            Text(
              phase == SessionPhase.focus
                  ? 'Pracuj w pełnym skupieniu.'
                  : phase == SessionPhase.breakTime
                      ? 'Weź oddech, rozciągnij się, napij wody.'
                      : 'Naciśnij „Start”, aby rozpocząć blok ${widget.focusMinutes} min.',
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            // Przyciski sterujące
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (!_isRunning)
                  ElevatedButton.icon(
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Start'),
                    onPressed: _start,
                  )
                else
                  ElevatedButton.icon(
                    icon: const Icon(Icons.pause),
                    label: const Text('Pauza'),
                    onPressed: _pause,
                  ),
                const SizedBox(width: 12),
                OutlinedButton.icon(
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                  onPressed: _reset,
                ),
                if (isBreak) ...[
                  const SizedBox(width: 12),
                  TextButton(
                    onPressed: _skipBreak,
                    child: const Text('Pomiń przerwę'),
                  ),
                ]

              ],
            ),
            const SizedBox(height: 12),
            // Info o konfiguracji (na później pod tryby)
            Text(
              'Tryb: ${widget.focusMinutes} min pracy / ${widget.breakMinutes} min przerwy',
              style: theme.textTheme.bodySmall?.copyWith(color: Colors.black54),
            ),
            if (widget.modeName != null)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  'Wybrany tryb: ${widget.modeName}',
                  style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: Colors.black54),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
