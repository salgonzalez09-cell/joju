// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class CustomDataChoferStruct extends FFFirebaseStruct {
  CustomDataChoferStruct({
    String? name,
    LatLng? ubicacionChofer,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _name = name,
        _ubicacionChofer = ubicacionChofer,
        super(firestoreUtilData);

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "UbicacionChofer" field.
  LatLng? _ubicacionChofer;
  LatLng? get ubicacionChofer => _ubicacionChofer;
  set ubicacionChofer(LatLng? val) => _ubicacionChofer = val;

  bool hasUbicacionChofer() => _ubicacionChofer != null;

  static CustomDataChoferStruct fromMap(Map<String, dynamic> data) =>
      CustomDataChoferStruct(
        name: data['name'] as String?,
        ubicacionChofer: data['UbicacionChofer'] as LatLng?,
      );

  static CustomDataChoferStruct? maybeFromMap(dynamic data) => data is Map
      ? CustomDataChoferStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'UbicacionChofer': _ubicacionChofer,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'UbicacionChofer': serializeParam(
          _ubicacionChofer,
          ParamType.LatLng,
        ),
      }.withoutNulls;

  static CustomDataChoferStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      CustomDataChoferStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        ubicacionChofer: deserializeParam(
          data['UbicacionChofer'],
          ParamType.LatLng,
          false,
        ),
      );

  @override
  String toString() => 'CustomDataChoferStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is CustomDataChoferStruct &&
        name == other.name &&
        ubicacionChofer == other.ubicacionChofer;
  }

  @override
  int get hashCode => const ListEquality().hash([name, ubicacionChofer]);
}

CustomDataChoferStruct createCustomDataChoferStruct({
  String? name,
  LatLng? ubicacionChofer,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    CustomDataChoferStruct(
      name: name,
      ubicacionChofer: ubicacionChofer,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

CustomDataChoferStruct? updateCustomDataChoferStruct(
  CustomDataChoferStruct? customDataChofer, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    customDataChofer
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addCustomDataChoferStructData(
  Map<String, dynamic> firestoreData,
  CustomDataChoferStruct? customDataChofer,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (customDataChofer == null) {
    return;
  }
  if (customDataChofer.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && customDataChofer.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final customDataChoferData =
      getCustomDataChoferFirestoreData(customDataChofer, forFieldValue);
  final nestedData =
      customDataChoferData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = customDataChofer.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getCustomDataChoferFirestoreData(
  CustomDataChoferStruct? customDataChofer, [
  bool forFieldValue = false,
]) {
  if (customDataChofer == null) {
    return {};
  }
  final firestoreData = mapToFirestore(customDataChofer.toMap());

  // Add any Firestore field values
  customDataChofer.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getCustomDataChoferListFirestoreData(
  List<CustomDataChoferStruct>? customDataChofers,
) =>
    customDataChofers
        ?.map((e) => getCustomDataChoferFirestoreData(e, true))
        .toList() ??
    [];
