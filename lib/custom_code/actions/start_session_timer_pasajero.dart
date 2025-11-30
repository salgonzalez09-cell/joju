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
Future<void> startSessionTimerPasajero(
    BuildContext context, int timeoutMinutes) async {
  _sessionTimer?.cancel(); // Cancel any existing timer

  _sessionTimer = Timer(Duration(minutes: timeoutMinutes), () async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      try {
        await FirebaseFirestore.instance
            .collection('joju_users')
            .doc(user.uid)
            .update({
          // General session flags
          'isActive': false,
          'isLoggedIntruefalse': false,
          'IsSessionExpired_Pasajero': true,
          'lastActive_pasajero': FieldValue.serverTimestamp(),
          'Pasajero_LogoutTime': FieldValue.serverTimestamp(),

          // Passenger flags
          'Pasajero_IsActive': false,
          'Pasajero_IsLoggedIn': false,

          // Chofer flags (reset too, to avoid role confusion)
          'Chofer_IsActive': false,
          'Chofer_IsLoggedIn': false,
        });

        await FirebaseAuth.instance.signOut();

        // Show dialog before redirecting
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text('Sesión finalizada'),
              content: Text('Has sido desconectado por inactividad.'),
              actions: [
                TextButton(
                  onPressed: () async {
                    Navigator.of(context).pop(); // Close the dialog

                    // Wait briefly to ensure dialog closes and UI updates
                    await Future.delayed(Duration(milliseconds: 500));

                    // Navigate to welcome screen
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/welcome', // <-- replace with your actual welcome route name
                      (route) => false, // clears the navigation stack
                    );
                  },
                  child: Text('Aceptar'),
                ),
              ],
            );
          },
        );
      } catch (e) {
        print('Error al cerrar sesión por inactividad: $e');
      }
    }
  });
}

/// Resets the session timer (e.g., on user activity).
Future<void> resetSessionTimer(BuildContext context, int timeoutMinutes) async {
  await startSessionTimerPasajero(context, timeoutMinutes);
}
