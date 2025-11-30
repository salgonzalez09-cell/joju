import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pasajero_colectar_nbre_cedula_naci_widget.dart'
    show PasajeroColectarNbreCedulaNaciWidget;
import 'package:flutter/material.dart';

class PasajeroColectarNbreCedulaNaciModel
    extends FlutterFlowModel<PasajeroColectarNbreCedulaNaciWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for pasajeroNombre widget.
  FocusNode? pasajeroNombreFocusNode;
  TextEditingController? pasajeroNombreTextController;
  String? Function(BuildContext, String?)?
      pasajeroNombreTextControllerValidator;
  // State field(s) for cedulanumero widget.
  FocusNode? cedulanumeroFocusNode;
  TextEditingController? cedulanumeroTextController;
  String? Function(BuildContext, String?)? cedulanumeroTextControllerValidator;
  // State field(s) for pasajeroTelefono widget.
  FocusNode? pasajeroTelefonoFocusNode;
  TextEditingController? pasajeroTelefonoTextController;
  String? Function(BuildContext, String?)?
      pasajeroTelefonoTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    pasajeroNombreFocusNode?.dispose();
    pasajeroNombreTextController?.dispose();

    cedulanumeroFocusNode?.dispose();
    cedulanumeroTextController?.dispose();

    pasajeroTelefonoFocusNode?.dispose();
    pasajeroTelefonoTextController?.dispose();
  }
}
