import 'package:shared_preferences/shared_preferences.dart';

const String Keytext = 'title_key';
const String KeyDesc = 'desc_key';
const String keyOnboarding = 'Onboarding_seen';

final class Pref {
  late final SharedPreferences prefs;
  Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  void SaveText(String title) {
    prefs.setString(Keytext, title);
  }

  String? getText() {
    return prefs.getString(Keytext);
  }

  void SaveDesc(String desc) {
    prefs.setString(KeyDesc, desc);
  }

  String? getDesc() {
    return prefs.getString(KeyDesc);
  }

  Future<void> setOnboardingSeen(bool seen) async {
    await prefs.setBool(keyOnboarding, seen);
  }

  bool getOnboarding() {
    return prefs.getBool(keyOnboarding) ?? false;
  }
}
