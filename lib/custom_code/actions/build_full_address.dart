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

Future<String> buildFullAddress(
  String city,
  String street,
  String house,
  String? corpus,
  String? building,
  String? appartment,
  String zip,
) async {
  String address = "$zip, г. $city, ул. $street, д. $house";

  if (building != null && building.isNotEmpty) {
    address += ", стр. $building";
  }
  if (corpus != null && corpus.isNotEmpty) {
    address += ", корп. $corpus";
  }
  if (appartment != null && appartment.isNotEmpty) {
    address += ", кв. $appartment";
  }

  return address;
}
