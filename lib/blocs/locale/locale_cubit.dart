import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit() : super(const Locale('ar', 'SA'));

  bool get isArabic => state.languageCode == 'ar';
  bool get isEnglish => state.languageCode == 'en';

  void setArabic() => emit(const Locale('ar', 'SA'));
  void setEnglish() => emit(const Locale('en', 'US'));

  void toggleLocale() {
    if (isArabic) {
      setEnglish();
    } else {
      setArabic();
    }
  }
}
