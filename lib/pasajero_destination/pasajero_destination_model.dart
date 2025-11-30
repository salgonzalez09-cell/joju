import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dart:async';
import 'pasajero_destination_widget.dart' show PasajeroDestinationWidget;
import 'package:flutter/material.dart';

class PasajeroDestinationModel
    extends FlutterFlowModel<PasajeroDestinationWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Destino widget.
  FocusNode? destinoFocusNode;
  TextEditingController? destinoTextController;
  String? Function(BuildContext, String?)? destinoTextControllerValidator;
  Completer<JojuUsersRecord>? documentRequestCompleter;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    destinoFocusNode?.dispose();
    destinoTextController?.dispose();
  }

  /// Additional helper methods.
  Future waitForDocumentRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = documentRequestCompleter?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
