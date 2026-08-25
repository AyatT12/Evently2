import 'package:flutter/cupertino.dart';

class LangProvider extends ChangeNotifier {
  String selectedLanguageCode = "en";

  Locale get locale => Locale(selectedLanguageCode);

  bool get isArabic => selectedLanguageCode == "ar";

  void changeLang() {
    selectedLanguageCode = selectedLanguageCode == "en" ? "ar" : "en";
    notifyListeners();
  }

  void setLang(String code) {
    if (selectedLanguageCode == code) return;
    selectedLanguageCode = code;
    notifyListeners();
  }
}
