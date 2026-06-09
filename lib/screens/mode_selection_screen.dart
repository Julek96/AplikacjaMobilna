import 'package:flutter/material.dart';
import '../models/work_mode.dart';
import 'timer_screen.dart';
import '../services/prefs_service.dart';

class ModeSelectionScreen extends StatelessWidget {
  const ModeSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wybierz tryb pracy')),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: workModes.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 1.05,
        ),
        itemBuilder: (context, index) {
          final mode = workModes[index];
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 2,
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () async {
                // 1) zapamietaj wybor
                await PrefsService().saveLastModeId(mode.id);
                // 2) przejście do timera z wybranymi czasami
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TimerScreen(
                      focusMinutes: mode.focusMinutes,
                      breakMinutes: mode.breakMinutes,
                    ),
                  ),
                );
                // (opcjonalnie można dodać SnackBar z potwierdzeniem wyboru)
              },
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(mode.icon, style: const TextStyle(fontSize: 28)),
                    const SizedBox(height: 8),
                    Text(mode.name,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    Text(
                      mode.description,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${mode.focusMinutes}/${mode.breakMinutes} min',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
