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

import 'dart:convert';
import 'package:http/http.dart' as http;

Future<List<dynamic>> yandexGeocodeRequest(
  String apiKey,
  String address,
) async {
  try {
    final encodedAddress = Uri.encodeComponent(address);
    final url =
        'https://geocode-maps.yandex.ru/1.x/?format=json&apikey=$apiKey&geocode=$encodedAddress';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);

      final featureMemberList =
          data['response']?['GeoObjectCollection']?['featureMember'];

      if (featureMemberList != null && featureMemberList is List) {
        return featureMemberList;
      } else {
        return [];
      }
    } else {
      print('Error: HTTP ${response.statusCode}');
      return [];
    }
  } catch (e) {
    print('Exception: $e');
    return [];
  }
}
