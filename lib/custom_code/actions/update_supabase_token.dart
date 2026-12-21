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

import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:cloud_functions/cloud_functions.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// We'll store the subscription at a global or static level
// so it persists beyond this function call.
StreamSubscription<firebase_auth.User?>? _authWatcher;
Future<void>? _tokenRefreshInFlight;

Future<void> updateSupabaseToken() async {
  try {
    // 1) If we haven't already set up the listener, do it now.
    if (_authWatcher == null) {
      _authWatcher = firebase_auth.FirebaseAuth.instance
          .userChanges()
          .listen((firebase_auth.User? user) async {
        if (user == null) {
          await Supabase.instance.client.auth.signOut();
          debugPrint('Signed out of Supabase because Firebase user is null.');
        } else {
          await _fetchAndSetSupabaseToken(user);
        }
      });
      debugPrint('Auth watcher set up successfully.');
    } else {
      debugPrint('Auth watcher already set up.');
    }

    // 2) If a user is currently signed in, do an immediate token update.
    final user = firebase_auth.FirebaseAuth.instance.currentUser;
    if (user != null) {
      await _fetchAndSetSupabaseToken(user);
    } else {
      await Supabase.instance.client.auth.signOut();
      debugPrint('No user currently signed in; signed out from Supabase.');
    }
  } catch (e, st) {
    debugPrint('Error in updateSupabaseTokenAction: $e $st');
  }
}

// Helper to fetch the token and update Supabase with deduplication and timeout.
Future<void> _fetchAndSetSupabaseToken(firebase_auth.User user) {
  final inFlight = _tokenRefreshInFlight;
  if (inFlight != null) return inFlight;
  final future = _doFetchAndSetSupabaseToken(user).whenComplete(() {
    _tokenRefreshInFlight = null;
  });
  _tokenRefreshInFlight = future;
  return future;
}

Future<void> _doFetchAndSetSupabaseToken(firebase_auth.User user) async {
  try {
    final firebaseToken = await user.getIdToken();
    final callable = FirebaseFunctions.instance.httpsCallable(
      'mintSupabaseToken',
      options: HttpsCallableOptions(timeout: const Duration(seconds: 10)),
    );
    final response = await callable.call({
      'token': firebaseToken,
      'userId': user.uid,
    });

    final data = response.data;
    if (data == null || data['access_token'] == null) {
      debugPrint('No supaToken in Cloud Function response!');
      return;
    }

    final supaToken = data['access_token'] as String;
    Supabase.instance.client.headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $supaToken',
    };
    Supabase.instance.client.rest.setAuth(supaToken);
    Supabase.instance.client.realtime.setAuth(supaToken);

    debugPrint('Supabase token updated successfully for user ${user.uid}.');
  } catch (e, st) {
    debugPrint('Error fetching/setting Supabase token: $e $st');
  }
}
