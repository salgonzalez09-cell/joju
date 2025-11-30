// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ChoferStruct extends FFFirebaseStruct {
  ChoferStruct({
    String? choferName,
    String? choferLicencia,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _choferName = choferName,
        _choferLicencia = choferLicencia,
        super(firestoreUtilData);

  // "Chofer_Name" field.
  String? _choferName;
  String get choferName => _choferName ?? '';
  set choferName(String? val) => _choferName = val;

  bool hasChoferName() => _choferName != null;

  // "Chofer_Licencia" field.
  String? _choferLicencia;
  String get choferLicencia => _choferLicencia ?? '';
  set choferLicencia(String? val) => _choferLicencia = val;

  bool hasChoferLicencia() => _choferLicencia != null;

  static ChoferStruct fromMap(Map<String, dynamic> data) => ChoferStruct(
        choferName: data['Chofer_Name'] as String?,
        choferLicencia: data['Chofer_Licencia'] as String?,
      );

  static ChoferStruct? maybeFromMap(dynamic data) =>
      data is Map ? ChoferStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'Chofer_Name': _choferName,
        'Chofer_Licencia': _choferLicencia,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Chofer_Name': serializeParam(
          _choferName,
          ParamType.String,
        ),
        'Chofer_Licencia': serializeParam(
          _choferLicencia,
          ParamType.String,
        ),
      }.withoutNulls;

  static ChoferStruct fromSerializableMap(Map<String, dynamic> data) =>
      ChoferStruct(
        choferName: deserializeParam(
          data['Chofer_Name'],
          ParamType.String,
          false,
        ),
        choferLicencia: deserializeParam(
          data['Chofer_Licencia'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ChoferStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ChoferStruct &&
        choferName == other.choferName &&
        choferLicencia == other.choferLicencia;
  }

  @override
  int get hashCode => const ListEquality().hash([choferName, choferLicencia]);
}

ChoferStruct createChoferStruct({
  String? choferName,
  String? choferLicencia,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ChoferStruct(
      choferName: choferName,
      choferLicencia: choferLicencia,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ChoferStruct? updateChoferStruct(
  ChoferStruct? chofer, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    chofer
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addChoferStructData(
  Map<String, dynamic> firestoreData,
  ChoferStruct? chofer,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (chofer == null) {
    return;
  }
  if (chofer.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && chofer.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final choferData = getChoferFirestoreData(chofer, forFieldValue);
  final nestedData = choferData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = chofer.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getChoferFirestoreData(
  ChoferStruct? chofer, [
  bool forFieldValue = false,
]) {
  if (chofer == null) {
    return {};
  }
  final firestoreData = mapToFirestore(chofer.toMap());

  // Add any Firestore field values
  chofer.firestoreUtilData.fieldValues.forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getChoferListFirestoreData(
  List<ChoferStruct>? chofers,
) =>
    chofers?.map((e) => getChoferFirestoreData(e, true)).toList() ?? [];
