import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'chofer_foto_perfil_widget.dart' show ChoferFotoPerfilWidget;
import 'package:flutter/material.dart';

class ChoferFotoPerfilModel extends FlutterFlowModel<ChoferFotoPerfilWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataOat = false;
  FFUploadedFile uploadedLocalFile_uploadDataOat =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // State field(s) for CodicoEspcialChofer widget.
  FocusNode? codicoEspcialChoferFocusNode;
  TextEditingController? codicoEspcialChoferTextController;
  String? Function(BuildContext, String?)?
      codicoEspcialChoferTextControllerValidator;
  bool isDataUploading_uploadDataDz5 = false;
  FFUploadedFile uploadedLocalFile_uploadDataDz5 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataDz5 = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    codicoEspcialChoferFocusNode?.dispose();
    codicoEspcialChoferTextController?.dispose();
  }
}
