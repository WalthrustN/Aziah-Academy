import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Stores the best star score (0-3) for every level on the device.
class Progress extends ChangeNotifier {
  Progress._();
  static final Progress instance = Progress._();

  SharedPreferences? _prefs;

  Future<void> load() async {
    _prefs = await SharedPreferences.getInstance();
    notifyListeners();
  }

  int stars(String levelId) => _prefs?.getInt('stars_$levelId') ?? 0;

  int totalStars(Iterable<String> levelIds) =>
      levelIds.fold(0, (sum, id) => sum + stars(id));

  Future<void> recordStars(String levelId, int value) async {
    if (value <= stars(levelId)) return;
    await _prefs?.setInt('stars_$levelId', value);
    notifyListeners();
  }

  Future<void> resetAll() async {
    await _prefs?.clear();
    notifyListeners();
  }
}

/// 5/5 first-try answers = 3 stars, one miss = 2, otherwise 1 for finishing.
int starsFor(int firstTryCorrect, int total) {
  if (firstTryCorrect >= total) return 3;
  if (firstTryCorrect >= total - 1) return 2;
  return 1;
}
