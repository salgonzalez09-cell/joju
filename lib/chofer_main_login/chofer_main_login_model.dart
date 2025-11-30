import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'chofer_main_login_widget.dart' show ChoferMainLoginWidget;
import 'package:flutter/material.dart';

class ChoferMainLoginModel extends FlutterFlowModel<ChoferMainLoginWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for correoElectronico widget.
  final correoElectronicoKey = GlobalKey();
  FocusNode? correoElectronicoFocusNode;
  TextEditingController? correoElectronicoTextController;
  String? correoElectronicoSelectedOption;
  String? Function(BuildContext, String?)?
      correoElectronicoTextControllerValidator;
  // State field(s) for password widget.
  final passwordKey = GlobalKey();
  FocusNode? passwordFocusNode;
  TextEditingController? passwordTextController;
  String? passwordSelectedOption;
  late bool passwordVisibility;
  String? Function(BuildContext, String?)? passwordTextControllerValidator;
  // State field(s) for Checkbox widget.
  bool? checkboxValue;

  @override
  void initState(BuildContext context) {
    passwordVisibility = false;
  }

  @override
  void dispose() {
    correoElectronicoFocusNode?.dispose();

    passwordFocusNode?.dispose();
  }
}
