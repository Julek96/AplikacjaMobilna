import 'package:shared_preferences/shared_preferences.dart';
import '../models/work_mode.dart';

class PrefsService {
  static const _kLastModeId = 'last_mode_id';

  /// Zapis ID trybu (np. 'pomodoro', 'deep_focus' itd.)
  Future<void> saveLastModeId(String modeId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kLastModeId, modeId);
  }

  /// Odczyt ID. Może zwrócić null, jeśli nic nie zapisano.
  Future<String?> loadLastModeId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_kLastModeId);
  }

  /// Pomocniczo: zwróć cały obiekt WorkMode na podstawie zapisanego ID.
  Future<WorkMode?> loadLastWorkMode() async {
    final id = await loadLastModeId();
    if (id == null) return null;
    try {
      return workModes.firstWhere((m) => m.id == id);
    } catch (_) {
      return null; // ID nie istnieje w aktualnej liście trybów
    }
  }
}
