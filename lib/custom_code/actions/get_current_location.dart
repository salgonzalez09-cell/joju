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

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
import 'package:geolocator/geolocator.dart';
import 'package:flutter/services.dart';

Future getCurrentLocation(
  String? latitude,
  String? longitude,
) async {
  try {
    // Check if location services are enabled
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled.');
    }

    // Check location permissions
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception(
          'Location permissions are permanently denied, we cannot request permissions.');
    }

    // Get current position
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    // Format location string
    String locationString = '${position.latitude}, ${position.longitude}';

    // Copy to clipboard
    await Clipboard.setData(ClipboardData(text: locationString));

    // Show confirmation (if context is available)
    // Note: In a real implementation, you'd need BuildContext to show SnackBar
    print('Current location: $locationString');
    print('Location copied to clipboard!');

    return {
      'latitude': position.latitude.toString(),
      'longitude': position.longitude.toString(),
      'locationString': locationString,
      'accuracy': position.accuracy,
      'timestamp': position.timestamp,
    };
  } catch (e) {
    print('Error getting location: $e');
    throw e;
  }
}
