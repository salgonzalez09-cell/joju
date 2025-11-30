// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class MarkerDataStruct extends FFFirebaseStruct {
  MarkerDataStruct({
    LatLng? markerData,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _markerData = markerData,
        super(firestoreUtilData);

  // "MarkerData" field.
  LatLng? _markerData;
  LatLng? get markerData => _markerData;
  set markerData(LatLng? val) => _markerData = val;

  bool hasMarkerData() => _markerData != null;

  static MarkerDataStruct fromMap(Map<String, dynamic> data) =>
      MarkerDataStruct(
        markerData: data['MarkerData'] as LatLng?,
      );

  static MarkerDataStruct? maybeFromMap(dynamic data) => data is Map
      ? MarkerDataStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'MarkerData': _markerData,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'MarkerData': serializeParam(
          _markerData,
          ParamType.LatLng,
        ),
      }.withoutNulls;

  static MarkerDataStruct fromSerializableMap(Map<String, dynamic> data) =>
      MarkerDataStruct(
        markerData: deserializeParam(
          data['MarkerData'],
          ParamType.LatLng,
          false,
        ),
      );

  @override
  String toString() => 'MarkerDataStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is MarkerDataStruct && markerData == other.markerData;
  }

  @override
  int get hashCode => const ListEquality().hash([markerData]);
}

MarkerDataStruct createMarkerDataStruct({
  LatLng? markerData,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    MarkerDataStruct(
      markerData: markerData,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

MarkerDataStruct? updateMarkerDataStruct(
  MarkerDataStruct? markerDataStruct, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    markerDataStruct
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addMarkerDataStructData(
  Map<String, dynamic> firestoreData,
  MarkerDataStruct? markerDataStruct,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (markerDataStruct == null) {
    return;
  }
  if (markerDataStruct.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && markerDataStruct.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final markerDataStructData =
      getMarkerDataFirestoreData(markerDataStruct, forFieldValue);
  final nestedData =
      markerDataStructData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = markerDataStruct.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getMarkerDataFirestoreData(
  MarkerDataStruct? markerDataStruct, [
  bool forFieldValue = false,
]) {
  if (markerDataStruct == null) {
    return {};
  }
  final firestoreData = mapToFirestore(markerDataStruct.toMap());

  // Add any Firestore field values
  markerDataStruct.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getMarkerDataListFirestoreData(
  List<MarkerDataStruct>? markerDataStructs,
) =>
    markerDataStructs
        ?.map((e) => getMarkerDataFirestoreData(e, true))
        .toList() ??
    [];
