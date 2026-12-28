import 'package:material_ui/material_ui.dart';
import '../utils/local_storage.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  bool _dailyReminders = true;
  bool _streakAlerts = true;
  bool _quizTips = true;
  String _reminderTime = '08:00 AM';

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  bool get dailyReminders => _dailyReminders;
  bool get streakAlerts => _streakAlerts;
  bool get quizTips => _quizTips;
  String get reminderTime => _reminderTime;

  Future<void> loadPreferences() async {
    final savedTheme = await LocalStorage.getString(StorageKeys.themeMode);
    if (savedTheme == 'dark') {
      _themeMode = ThemeMode.dark;
    } else if (savedTheme == 'light') {
      _themeMode = ThemeMode.light;
    }

    final notif = await LocalStorage.getJsonMap(StorageKeys.notifications);
    if (notif != null) {
      _dailyReminders = notif['dailyReminders'] as bool? ?? true;
      _streakAlerts = notif['streakAlerts'] as bool? ?? true;
      _quizTips = notif['quizTips'] as bool? ?? true;
      _reminderTime = notif['reminderTime'] as String? ?? '08:00 AM';
    }
    notifyListeners();
  }

  Future<void> toggleDarkMode(bool enabled) async {
    _themeMode = enabled ? ThemeMode.dark : ThemeMode.light;
    await LocalStorage.setString(StorageKeys.themeMode, enabled ? 'dark' : 'light');
    notifyListeners();
  }

  Future<void> updateNotifications({
    bool? dailyReminders,
    bool? streakAlerts,
    bool? quizTips,
    String? reminderTime,
  }) async {
    if (dailyReminders != null) _dailyReminders = dailyReminders;
    if (streakAlerts != null) _streakAlerts = streakAlerts;
    if (quizTips != null) _quizTips = quizTips;
    if (reminderTime != null) _reminderTime = reminderTime;

    await LocalStorage.setJson(StorageKeys.notifications, {
      'dailyReminders': _dailyReminders,
      'streakAlerts': _streakAlerts,
      'quizTips': _quizTips,
      'reminderTime': _reminderTime,
    });
    notifyListeners();
  }
}
