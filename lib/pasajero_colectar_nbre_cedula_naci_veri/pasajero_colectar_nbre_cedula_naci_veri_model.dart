import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pasajero_colectar_nbre_cedula_naci_veri_widget.dart'
    show PasajeroColectarNbreCedulaNaciVeriWidget;
import 'package:flutter/material.dart';

class PasajeroColectarNbreCedulaNaciVeriModel
    extends FlutterFlowModel<PasajeroColectarNbreCedulaNaciVeriWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for NombreCompleto widget.
  FocusNode? nombreCompletoFocusNode;
  TextEditingController? nombreCompletoTextController;
  String? Function(BuildContext, String?)?
      nombreCompletoTextControllerValidator;
  // State field(s) for cedulaNumero widget.
  FocusNode? cedulaNumeroFocusNode;
  TextEditingController? cedulaNumeroTextController;
  String? Function(BuildContext, String?)? cedulaNumeroTextControllerValidator;
  // State field(s) for pasajerotelefono widget.
  FocusNode? pasajerotelefonoFocusNode;
  TextEditingController? pasajerotelefonoTextController;
  String? Function(BuildContext, String?)?
      pasajerotelefonoTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nombreCompletoFocusNode?.dispose();
    nombreCompletoTextController?.dispose();

    cedulaNumeroFocusNode?.dispose();
    cedulaNumeroTextController?.dispose();

    pasajerotelefonoFocusNode?.dispose();
    pasajerotelefonoTextController?.dispose();
  }
}
