import 'package:shared_preferences/shared_preferences.dart';

const String Keytext = 'title_key';
const String KeyDesc = 'desc_key';
const String KeyOnboarding = 'Onboarding_seen';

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
  void SaveDesc(String desc){
    prefs.setString(KeyDesc,desc);
  }
  String? getDesc(){
    return prefs.getString(KeyDesc);
  }
  void Onboarding_screen(bool on_board){
    prefs.setBool(KeyOnboarding, on_board);
  }
  bool getOnboarding(){
    return prefs.getBool(KeyOnboarding) ?? false;
  }
}
