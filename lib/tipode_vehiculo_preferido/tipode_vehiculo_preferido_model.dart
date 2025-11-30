import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'tipode_vehiculo_preferido_widget.dart'
    show TipodeVehiculoPreferidoWidget;
import 'package:flutter/material.dart';

class TipodeVehiculoPreferidoModel
    extends FlutterFlowModel<TipodeVehiculoPreferidoWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for vehiculoPreferido widget.
  String? vehiculoPreferidoValue;
  FormFieldController<String>? vehiculoPreferidoValueController;
  // State field(s) for pinnumero widget.
  FocusNode? pinnumeroFocusNode;
  TextEditingController? pinnumeroTextController;
  String? Function(BuildContext, String?)? pinnumeroTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    pinnumeroFocusNode?.dispose();
    pinnumeroTextController?.dispose();
  }
}
