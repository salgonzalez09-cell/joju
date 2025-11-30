// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

/// For fingerprint
class CredentialDataStruct extends FFFirebaseStruct {
  CredentialDataStruct({
    String? userEmailChofer,
    String? userPasswordChofer,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _userEmailChofer = userEmailChofer,
        _userPasswordChofer = userPasswordChofer,
        super(firestoreUtilData);

  // "userEmailChofer" field.
  String? _userEmailChofer;
  String get userEmailChofer => _userEmailChofer ?? '';
  set userEmailChofer(String? val) => _userEmailChofer = val;

  bool hasUserEmailChofer() => _userEmailChofer != null;

  // "userPasswordChofer" field.
  String? _userPasswordChofer;
  String get userPasswordChofer => _userPasswordChofer ?? '';
  set userPasswordChofer(String? val) => _userPasswordChofer = val;

  bool hasUserPasswordChofer() => _userPasswordChofer != null;

  static CredentialDataStruct fromMap(Map<String, dynamic> data) =>
      CredentialDataStruct(
        userEmailChofer: data['userEmailChofer'] as String?,
        userPasswordChofer: data['userPasswordChofer'] as String?,
      );

  static CredentialDataStruct? maybeFromMap(dynamic data) => data is Map
      ? CredentialDataStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'userEmailChofer': _userEmailChofer,
        'userPasswordChofer': _userPasswordChofer,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'userEmailChofer': serializeParam(
          _userEmailChofer,
          ParamType.String,
        ),
        'userPasswordChofer': serializeParam(
          _userPasswordChofer,
          ParamType.String,
        ),
      }.withoutNulls;

  static CredentialDataStruct fromSerializableMap(Map<String, dynamic> data) =>
      CredentialDataStruct(
        userEmailChofer: deserializeParam(
          data['userEmailChofer'],
          ParamType.String,
          false,
        ),
        userPasswordChofer: deserializeParam(
          data['userPasswordChofer'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'CredentialDataStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CredentialDataStruct &&
        userEmailChofer == other.userEmailChofer &&
        userPasswordChofer == other.userPasswordChofer;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([userEmailChofer, userPasswordChofer]);
}

CredentialDataStruct createCredentialDataStruct({
  String? userEmailChofer,
  String? userPasswordChofer,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    CredentialDataStruct(
      userEmailChofer: userEmailChofer,
      userPasswordChofer: userPasswordChofer,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

CredentialDataStruct? updateCredentialDataStruct(
  CredentialDataStruct? credentialData, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    credentialData
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addCredentialDataStructData(
  Map<String, dynamic> firestoreData,
  CredentialDataStruct? credentialData,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (credentialData == null) {
    return;
  }
  if (credentialData.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && credentialData.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final credentialDataData =
      getCredentialDataFirestoreData(credentialData, forFieldValue);
  final nestedData =
      credentialDataData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = credentialData.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getCredentialDataFirestoreData(
  CredentialDataStruct? credentialData, [
  bool forFieldValue = false,
]) {
  if (credentialData == null) {
    return {};
  }
  final firestoreData = mapToFirestore(credentialData.toMap());

  // Add any Firestore field values
  credentialData.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getCredentialDataListFirestoreData(
  List<CredentialDataStruct>? credentialDatas,
) =>
    credentialDatas
        ?.map((e) => getCredentialDataFirestoreData(e, true))
        .toList() ??
    [];
