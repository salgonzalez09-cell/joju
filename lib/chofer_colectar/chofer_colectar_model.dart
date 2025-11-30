import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'chofer_colectar_widget.dart' show ChoferColectarWidget;
import 'package:flutter/material.dart';

class ChoferColectarModel extends FlutterFlowModel<ChoferColectarWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Nombre widget.
  FocusNode? nombreFocusNode;
  TextEditingController? nombreTextController;
  String? Function(BuildContext, String?)? nombreTextControllerValidator;
  // State field(s) for Telefono widget.
  FocusNode? telefonoFocusNode;
  TextEditingController? telefonoTextController;
  String? Function(BuildContext, String?)? telefonoTextControllerValidator;
  // State field(s) for RegistroVehiculo widget.
  FocusNode? registroVehiculoFocusNode;
  TextEditingController? registroVehiculoTextController;
  String? Function(BuildContext, String?)?
      registroVehiculoTextControllerValidator;
  // State field(s) for NumberoDeLicencia widget.
  FocusNode? numberoDeLicenciaFocusNode;
  TextEditingController? numberoDeLicenciaTextController;
  String? Function(BuildContext, String?)?
      numberoDeLicenciaTextControllerValidator;
  // State field(s) for Placa widget.
  FocusNode? placaFocusNode;
  TextEditingController? placaTextController;
  String? Function(BuildContext, String?)? placaTextControllerValidator;
  // State field(s) for MarcaDeVehiculo widget.
  FocusNode? marcaDeVehiculoFocusNode;
  TextEditingController? marcaDeVehiculoTextController;
  String? Function(BuildContext, String?)?
      marcaDeVehiculoTextControllerValidator;
  // State field(s) for ModeloDeVehiculo widget.
  FocusNode? modeloDeVehiculoFocusNode;
  TextEditingController? modeloDeVehiculoTextController;
  String? Function(BuildContext, String?)?
      modeloDeVehiculoTextControllerValidator;
  // State field(s) for TIpoDeCarro widget.
  String? tIpoDeCarroValue;
  FormFieldController<String>? tIpoDeCarroValueController;
  // State field(s) for ColorDeVehiculo widget.
  String? colorDeVehiculoValue;
  FormFieldController<String>? colorDeVehiculoValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nombreFocusNode?.dispose();
    nombreTextController?.dispose();

    telefonoFocusNode?.dispose();
    telefonoTextController?.dispose();

    registroVehiculoFocusNode?.dispose();
    registroVehiculoTextController?.dispose();

    numberoDeLicenciaFocusNode?.dispose();
    numberoDeLicenciaTextController?.dispose();

    placaFocusNode?.dispose();
    placaTextController?.dispose();

    marcaDeVehiculoFocusNode?.dispose();
    marcaDeVehiculoTextController?.dispose();

    modeloDeVehiculoFocusNode?.dispose();
    modeloDeVehiculoTextController?.dispose();
  }
}
