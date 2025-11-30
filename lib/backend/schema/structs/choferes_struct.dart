// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ChoferesStruct extends FFFirebaseStruct {
  ChoferesStruct({
    String? choferName,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _choferName = choferName,
        super(firestoreUtilData);

  // "ChoferName" field.
  String? _choferName;
  String get choferName => _choferName ?? '';
  set choferName(String? val) => _choferName = val;

  bool hasChoferName() => _choferName != null;

  static ChoferesStruct fromMap(Map<String, dynamic> data) => ChoferesStruct(
        choferName: data['ChoferName'] as String?,
      );

  static ChoferesStruct? maybeFromMap(dynamic data) =>
      data is Map ? ChoferesStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'ChoferName': _choferName,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'ChoferName': serializeParam(
          _choferName,
          ParamType.String,
        ),
      }.withoutNulls;

  static ChoferesStruct fromSerializableMap(Map<String, dynamic> data) =>
      ChoferesStruct(
        choferName: deserializeParam(
          data['ChoferName'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ChoferesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ChoferesStruct && choferName == other.choferName;
  }

  @override
  int get hashCode => const ListEquality().hash([choferName]);
}

ChoferesStruct createChoferesStruct({
  String? choferName,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ChoferesStruct(
      choferName: choferName,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ChoferesStruct? updateChoferesStruct(
  ChoferesStruct? choferes, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    choferes
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addChoferesStructData(
  Map<String, dynamic> firestoreData,
  ChoferesStruct? choferes,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (choferes == null) {
    return;
  }
  if (choferes.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && choferes.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final choferesData = getChoferesFirestoreData(choferes, forFieldValue);
  final nestedData = choferesData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = choferes.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getChoferesFirestoreData(
  ChoferesStruct? choferes, [
  bool forFieldValue = false,
]) {
  if (choferes == null) {
    return {};
  }
  final firestoreData = mapToFirestore(choferes.toMap());

  // Add any Firestore field values
  choferes.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getChoferesListFirestoreData(
  List<ChoferesStruct>? choferess,
) =>
    choferess?.map((e) => getChoferesFirestoreData(e, true)).toList() ?? [];
