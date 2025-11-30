// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

Timer? _sessionTimer;

/// Starts a session timer that logs out the user after [timeoutMinutes] of inactivity.
Future<void> startSessionTimer(BuildContext context, int timeoutMinutes) async {
  _sessionTimer?.cancel(); // Cancel any existing timer

  _sessionTimer = Timer(Duration(minutes: timeoutMinutes), () async {
    final user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      try {
        // Show dialog first, then handle logout inside the button
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text('Sesión finalizada'),
              content: Text(
                  'Se ha cerrado la sesión por inactividad. Vuelva a iniciar sesión.'),
              actions: [
                TextButton(
                  onPressed: () async {
                    Navigator.of(context).pop(); // Close the dialog

                    try {
                      await FirebaseFirestore.instance
                          .collection('joju_users')
                          .doc(user.uid)
                          .update({
                        'isLoggedIntruefalse': false,
                        'isloggedIn_Chofer': false,
                        'IsSessionExpired_Chofer': true,
                        'lastActive_Chofer': FieldValue.serverTimestamp(),
                        'Chofer_LastActivity': FieldValue.serverTimestamp(),
                        'Chofer_LogoutTime': FieldValue.serverTimestamp(),
                      });

                      await FirebaseAuth.instance.signOut();
                    } catch (e) {
                      print('Error during logout: $e');
                    }

                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/login',
                      (route) => false,
                    );
                  },
                  child: Text('OK'),
                ),
              ],
            );
          },
        );
      } catch (e) {
        print('Session timeout error: $e');
        // Optionally show an error dialog or log to analytics
      }
    }
  });
}

/// Resets the session timer (e.g., on user activity).
Future<void> resetSessionTimer(BuildContext context, int timeoutMinutes) async {
  await startSessionTimer(context, timeoutMinutes);
}
