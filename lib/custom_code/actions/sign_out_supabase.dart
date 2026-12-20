// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<String> signOutSupabase(BuildContext context) async {
  final supabase = Supabase.instance.client; // <-- добавили здесь

  try {
    // Принудительный выход из Supabase
    await supabase.auth.signOut();

    // Очистка SharedPreferences на устройстве (если FlutterFlow там хранит токен)
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    debugPrint('Supabase token и internal cache очищены');

    return 'Supabase token и internal cache успешно очищены';
  } catch (e, st) {
    debugPrint('Ошибка при очистке Supabase token: $e');
    debugPrintStack(stackTrace: st);
    return 'Ошибка при очистке Supabase token: $e';
  }
}
