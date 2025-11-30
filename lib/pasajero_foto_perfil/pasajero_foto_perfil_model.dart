import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pasajero_foto_perfil_widget.dart' show PasajeroFotoPerfilWidget;
import 'package:flutter/material.dart';

class PasajeroFotoPerfilModel
    extends FlutterFlowModel<PasajeroFotoPerfilWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataI6b = false;
  FFUploadedFile uploadedLocalFile_uploadDataI6b =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  bool isDataUploading_uploadDataXuh = false;
  FFUploadedFile uploadedLocalFile_uploadDataXuh =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataXuh = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
