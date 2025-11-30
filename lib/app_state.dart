import 'package:flutter/material.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _biometricEnabledChofer =
          prefs.getBool('ff_biometricEnabledChofer') ?? _biometricEnabledChofer;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_storedCredentialsChofer')) {
        try {
          final serializedData =
              prefs.getString('ff_storedCredentialsChofer') ?? '{}';
          _storedCredentialsChofer = CredentialDataStruct.fromSerializableMap(
              jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    _safeInit(() {
      _userEmailChofer =
          prefs.getString('ff_userEmailChofer') ?? _userEmailChofer;
    });
    _safeInit(() {
      _userEmailPasajero =
          prefs.getString('ff_userEmailPasajero') ?? _userEmailPasajero;
    });
    _safeInit(() {
      _lastUserRole = prefs.getString('ff_lastUserRole') ?? _lastUserRole;
    });
    _safeInit(() {
      _userClavePasajero =
          prefs.getString('ff_userClavePasajero') ?? _userClavePasajero;
    });
    _safeInit(() {
      _userClaveChofer =
          prefs.getString('ff_userClaveChofer') ?? _userClaveChofer;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  String _imageurl = '';
  String get imageurl => _imageurl;
  set imageurl(String value) {
    _imageurl = value;
  }

  String _fullname = '';
  String get fullname => _fullname;
  set fullname(String value) {
    _fullname = value;
  }

  String _uploadedimage = '';
  String get uploadedimage => _uploadedimage;
  set uploadedimage(String value) {
    _uploadedimage = value;
  }

  String _username = '';
  String get username => _username;
  set username(String value) {
    _username = value;
  }

  bool _biometricEnabledChofer = false;
  bool get biometricEnabledChofer => _biometricEnabledChofer;
  set biometricEnabledChofer(bool value) {
    _biometricEnabledChofer = value;
    prefs.setBool('ff_biometricEnabledChofer', value);
  }

  CredentialDataStruct _storedCredentialsChofer = CredentialDataStruct();
  CredentialDataStruct get storedCredentialsChofer => _storedCredentialsChofer;
  set storedCredentialsChofer(CredentialDataStruct value) {
    _storedCredentialsChofer = value;
    prefs.setString('ff_storedCredentialsChofer', value.serialize());
  }

  void updateStoredCredentialsChoferStruct(
      Function(CredentialDataStruct) updateFn) {
    updateFn(_storedCredentialsChofer);
    prefs.setString(
        'ff_storedCredentialsChofer', _storedCredentialsChofer.serialize());
  }

  String _userEmailChofer = '';
  String get userEmailChofer => _userEmailChofer;
  set userEmailChofer(String value) {
    _userEmailChofer = value;
    prefs.setString('ff_userEmailChofer', value);
  }

  String _userEmailPasajero = '';
  String get userEmailPasajero => _userEmailPasajero;
  set userEmailPasajero(String value) {
    _userEmailPasajero = value;
    prefs.setString('ff_userEmailPasajero', value);
  }

  String _lastUserRole = '';
  String get lastUserRole => _lastUserRole;
  set lastUserRole(String value) {
    _lastUserRole = value;
    prefs.setString('ff_lastUserRole', value);
  }

  List<CustomDataChoferStruct> _MarkerDataList = [];
  List<CustomDataChoferStruct> get MarkerDataList => _MarkerDataList;
  set MarkerDataList(List<CustomDataChoferStruct> value) {
    _MarkerDataList = value;
  }

  void addToMarkerDataList(CustomDataChoferStruct value) {
    MarkerDataList.add(value);
  }

  void removeFromMarkerDataList(CustomDataChoferStruct value) {
    MarkerDataList.remove(value);
  }

  void removeAtIndexFromMarkerDataList(int index) {
    MarkerDataList.removeAt(index);
  }

  void updateMarkerDataListAtIndex(
    int index,
    CustomDataChoferStruct Function(CustomDataChoferStruct) updateFn,
  ) {
    MarkerDataList[index] = updateFn(_MarkerDataList[index]);
  }

  void insertAtIndexInMarkerDataList(int index, CustomDataChoferStruct value) {
    MarkerDataList.insert(index, value);
  }

  double _SelecteLat = 0.0;
  double get SelecteLat => _SelecteLat;
  set SelecteLat(double value) {
    _SelecteLat = value;
  }

  double _selectedLng = 0.0;
  double get selectedLng => _selectedLng;
  set selectedLng(double value) {
    _selectedLng = value;
  }

  List<String> _clickedMarkerIds = [];
  List<String> get clickedMarkerIds => _clickedMarkerIds;
  set clickedMarkerIds(List<String> value) {
    _clickedMarkerIds = value;
  }

  void addToClickedMarkerIds(String value) {
    clickedMarkerIds.add(value);
  }

  void removeFromClickedMarkerIds(String value) {
    clickedMarkerIds.remove(value);
  }

  void removeAtIndexFromClickedMarkerIds(int index) {
    clickedMarkerIds.removeAt(index);
  }

  void updateClickedMarkerIdsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    clickedMarkerIds[index] = updateFn(_clickedMarkerIds[index]);
  }

  void insertAtIndexInClickedMarkerIds(int index, String value) {
    clickedMarkerIds.insert(index, value);
  }

  String _userClavePasajero = '';
  String get userClavePasajero => _userClavePasajero;
  set userClavePasajero(String value) {
    _userClavePasajero = value;
    prefs.setString('ff_userClavePasajero', value);
  }

  String _userClaveChofer = '';
  String get userClaveChofer => _userClaveChofer;
  set userClaveChofer(String value) {
    _userClaveChofer = value;
    prefs.setString('ff_userClaveChofer', value);
  }

  bool _shownotification = false;
  bool get shownotification => _shownotification;
  set shownotification(bool value) {
    _shownotification = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
