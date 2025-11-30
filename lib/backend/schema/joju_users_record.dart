import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class JojuUsersRecord extends FirestoreRecord {
  JojuUsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "Pasajero_nombre" field.
  String? _pasajeroNombre;
  String get pasajeroNombre => _pasajeroNombre ?? '';
  bool hasPasajeroNombre() => _pasajeroNombre != null;

  // "Pasajero_Cedula_Numero" field.
  String? _pasajeroCedulaNumero;
  String get pasajeroCedulaNumero => _pasajeroCedulaNumero ?? '';
  bool hasPasajeroCedulaNumero() => _pasajeroCedulaNumero != null;

  // "Pasajero_Telefono" field.
  String? _pasajeroTelefono;
  String get pasajeroTelefono => _pasajeroTelefono ?? '';
  bool hasPasajeroTelefono() => _pasajeroTelefono != null;

  // "Pasajero_Perfil_Foto" field.
  String? _pasajeroPerfilFoto;
  String get pasajeroPerfilFoto => _pasajeroPerfilFoto ?? '';
  bool hasPasajeroPerfilFoto() => _pasajeroPerfilFoto != null;

  // "Pasajero_Cedula_Frente" field.
  String? _pasajeroCedulaFrente;
  String get pasajeroCedulaFrente => _pasajeroCedulaFrente ?? '';
  bool hasPasajeroCedulaFrente() => _pasajeroCedulaFrente != null;

  // "Pasjero_Cedula_Alrevez" field.
  String? _pasjeroCedulaAlrevez;
  String get pasjeroCedulaAlrevez => _pasjeroCedulaAlrevez ?? '';
  bool hasPasjeroCedulaAlrevez() => _pasjeroCedulaAlrevez != null;

  // "Chofer_Nombre" field.
  String? _choferNombre;
  String get choferNombre => _choferNombre ?? '';
  bool hasChoferNombre() => _choferNombre != null;

  // "chofer_Licencia" field.
  String? _choferLicencia;
  String get choferLicencia => _choferLicencia ?? '';
  bool hasChoferLicencia() => _choferLicencia != null;

  // "chofer_Placa" field.
  String? _choferPlaca;
  String get choferPlaca => _choferPlaca ?? '';
  bool hasChoferPlaca() => _choferPlaca != null;

  // "chofer_telefono" field.
  String? _choferTelefono;
  String get choferTelefono => _choferTelefono ?? '';
  bool hasChoferTelefono() => _choferTelefono != null;

  // "Typo_De_Vehiculo" field.
  String? _typoDeVehiculo;
  String get typoDeVehiculo => _typoDeVehiculo ?? '';
  bool hasTypoDeVehiculo() => _typoDeVehiculo != null;

  // "Color_De_Vehiculo" field.
  String? _colorDeVehiculo;
  String get colorDeVehiculo => _colorDeVehiculo ?? '';
  bool hasColorDeVehiculo() => _colorDeVehiculo != null;

  // "Registro_Vehiculo" field.
  String? _registroVehiculo;
  String get registroVehiculo => _registroVehiculo ?? '';
  bool hasRegistroVehiculo() => _registroVehiculo != null;

  // "Chofer_Perfil_Foto" field.
  String? _choferPerfilFoto;
  String get choferPerfilFoto => _choferPerfilFoto ?? '';
  bool hasChoferPerfilFoto() => _choferPerfilFoto != null;

  // "Chofer_Licencia_Foto_Frente" field.
  String? _choferLicenciaFotoFrente;
  String get choferLicenciaFotoFrente => _choferLicenciaFotoFrente ?? '';
  bool hasChoferLicenciaFotoFrente() => _choferLicenciaFotoFrente != null;

  // "Chofer_Licencia_Foto_Alrevez" field.
  String? _choferLicenciaFotoAlrevez;
  String get choferLicenciaFotoAlrevez => _choferLicenciaFotoAlrevez ?? '';
  bool hasChoferLicenciaFotoAlrevez() => _choferLicenciaFotoAlrevez != null;

  // "Chofer_Registro_Foto_Frente" field.
  String? _choferRegistroFotoFrente;
  String get choferRegistroFotoFrente => _choferRegistroFotoFrente ?? '';
  bool hasChoferRegistroFotoFrente() => _choferRegistroFotoFrente != null;

  // "Chofer_Registro_Foto_Alrevez" field.
  String? _choferRegistroFotoAlrevez;
  String get choferRegistroFotoAlrevez => _choferRegistroFotoAlrevez ?? '';
  bool hasChoferRegistroFotoAlrevez() => _choferRegistroFotoAlrevez != null;

  // "Pasajero_Ubicacion" field.
  LatLng? _pasajeroUbicacion;
  LatLng? get pasajeroUbicacion => _pasajeroUbicacion;
  bool hasPasajeroUbicacion() => _pasajeroUbicacion != null;

  // "Chofer_Ubicacion" field.
  LatLng? _choferUbicacion;
  LatLng? get choferUbicacion => _choferUbicacion;
  bool hasChoferUbicacion() => _choferUbicacion != null;

  // "lastloginact_Chofer" field.
  DateTime? _lastloginactChofer;
  DateTime? get lastloginactChofer => _lastloginactChofer;
  bool hasLastloginactChofer() => _lastloginactChofer != null;

  // "lastloginact_Pasajero" field.
  DateTime? _lastloginactPasajero;
  DateTime? get lastloginactPasajero => _lastloginactPasajero;
  bool hasLastloginactPasajero() => _lastloginactPasajero != null;

  // "Chofer_LogoutTime" field.
  DateTime? _choferLogoutTime;
  DateTime? get choferLogoutTime => _choferLogoutTime;
  bool hasChoferLogoutTime() => _choferLogoutTime != null;

  // "Pasajero_LogoutTime" field.
  DateTime? _pasajeroLogoutTime;
  DateTime? get pasajeroLogoutTime => _pasajeroLogoutTime;
  bool hasPasajeroLogoutTime() => _pasajeroLogoutTime != null;

  // "isLoggedIntruefalse" field.
  bool? _isLoggedIntruefalse;
  bool get isLoggedIntruefalse => _isLoggedIntruefalse ?? false;
  bool hasIsLoggedIntruefalse() => _isLoggedIntruefalse != null;

  // "Chofer_LastActivity" field.
  DateTime? _choferLastActivity;
  DateTime? get choferLastActivity => _choferLastActivity;
  bool hasChoferLastActivity() => _choferLastActivity != null;

  // "IsSessionExpired_Chofer" field.
  bool? _isSessionExpiredChofer;
  bool get isSessionExpiredChofer => _isSessionExpiredChofer ?? false;
  bool hasIsSessionExpiredChofer() => _isSessionExpiredChofer != null;

  // "IsSessionExpired_Pasajero" field.
  bool? _isSessionExpiredPasajero;
  bool get isSessionExpiredPasajero => _isSessionExpiredPasajero ?? false;
  bool hasIsSessionExpiredPasajero() => _isSessionExpiredPasajero != null;

  // "Pasajero_LastActivity" field.
  DateTime? _pasajeroLastActivity;
  DateTime? get pasajeroLastActivity => _pasajeroLastActivity;
  bool hasPasajeroLastActivity() => _pasajeroLastActivity != null;

  // "isloggedIn_Chofer" field.
  bool? _isloggedInChofer;
  bool get isloggedInChofer => _isloggedInChofer ?? false;
  bool hasIsloggedInChofer() => _isloggedInChofer != null;

  // "lastActive_Chofer" field.
  DateTime? _lastActiveChofer;
  DateTime? get lastActiveChofer => _lastActiveChofer;
  bool hasLastActiveChofer() => _lastActiveChofer != null;

  // "Foto" field.
  String? _foto;
  String get foto => _foto ?? '';
  bool hasFoto() => _foto != null;

  // "MarcaDeVehiculo" field.
  String? _marcaDeVehiculo;
  String get marcaDeVehiculo => _marcaDeVehiculo ?? '';
  bool hasMarcaDeVehiculo() => _marcaDeVehiculo != null;

  // "ModeloDeVehiculo" field.
  String? _modeloDeVehiculo;
  String get modeloDeVehiculo => _modeloDeVehiculo ?? '';
  bool hasModeloDeVehiculo() => _modeloDeVehiculo != null;

  // "Pasajero_IsLoggedIn" field.
  bool? _pasajeroIsLoggedIn;
  bool get pasajeroIsLoggedIn => _pasajeroIsLoggedIn ?? false;
  bool hasPasajeroIsLoggedIn() => _pasajeroIsLoggedIn != null;

  // "Activated" field.
  bool? _activated;
  bool get activated => _activated ?? false;
  bool hasActivated() => _activated != null;

  // "Carro_Privado" field.
  bool? _carroPrivado;
  bool get carroPrivado => _carroPrivado ?? false;
  bool hasCarroPrivado() => _carroPrivado != null;

  // "Blocked_Pasajero" field.
  bool? _blockedPasajero;
  bool get blockedPasajero => _blockedPasajero ?? false;
  bool hasBlockedPasajero() => _blockedPasajero != null;

  // "Blocked_Chofer" field.
  bool? _blockedChofer;
  bool get blockedChofer => _blockedChofer ?? false;
  bool hasBlockedChofer() => _blockedChofer != null;

  // "Dia_Chofer_Blocqueado" field.
  DateTime? _diaChoferBlocqueado;
  DateTime? get diaChoferBlocqueado => _diaChoferBlocqueado;
  bool hasDiaChoferBlocqueado() => _diaChoferBlocqueado != null;

  // "Dia_Pasajero_Blocqueado" field.
  DateTime? _diaPasajeroBlocqueado;
  DateTime? get diaPasajeroBlocqueado => _diaPasajeroBlocqueado;
  bool hasDiaPasajeroBlocqueado() => _diaPasajeroBlocqueado != null;

  // "Blocqueador_de_chofer" field.
  String? _blocqueadorDeChofer;
  String get blocqueadorDeChofer => _blocqueadorDeChofer ?? '';
  bool hasBlocqueadorDeChofer() => _blocqueadorDeChofer != null;

  // "Blocqueador_de_Pasajero" field.
  String? _blocqueadorDePasajero;
  String get blocqueadorDePasajero => _blocqueadorDePasajero ?? '';
  bool hasBlocqueadorDePasajero() => _blocqueadorDePasajero != null;

  // "TransportePreferido" field.
  String? _transportePreferido;
  String get transportePreferido => _transportePreferido ?? '';
  bool hasTransportePreferido() => _transportePreferido != null;

  // "Pasajero_IsActive" field.
  bool? _pasajeroIsActive;
  bool get pasajeroIsActive => _pasajeroIsActive ?? false;
  bool hasPasajeroIsActive() => _pasajeroIsActive != null;

  // "sessionExpriresAt" field.
  DateTime? _sessionExpriresAt;
  DateTime? get sessionExpriresAt => _sessionExpriresAt;
  bool hasSessionExpriresAt() => _sessionExpriresAt != null;

  // "Destino" field.
  String? _destino;
  String get destino => _destino ?? '';
  bool hasDestino() => _destino != null;

  // "Destino_Historia" field.
  List<String>? _destinoHistoria;
  List<String> get destinoHistoria => _destinoHistoria ?? const [];
  bool hasDestinoHistoria() => _destinoHistoria != null;

  // "ridePIN" field.
  String? _ridePIN;
  String get ridePIN => _ridePIN ?? '';
  bool hasRidePIN() => _ridePIN != null;

  // "Codico_Especial_Pasajero" field.
  String? _codicoEspecialPasajero;
  String get codicoEspecialPasajero => _codicoEspecialPasajero ?? '';
  bool hasCodicoEspecialPasajero() => _codicoEspecialPasajero != null;

  // "Codico_Especial_Choferes" field.
  String? _codicoEspecialChoferes;
  String get codicoEspecialChoferes => _codicoEspecialChoferes ?? '';
  bool hasCodicoEspecialChoferes() => _codicoEspecialChoferes != null;

  // "Chofer_MiembroPagado" field.
  String? _choferMiembroPagado;
  String get choferMiembroPagado => _choferMiembroPagado ?? '';
  bool hasChoferMiembroPagado() => _choferMiembroPagado != null;

  // "RememberMe_Chofer" field.
  bool? _rememberMeChofer;
  bool get rememberMeChofer => _rememberMeChofer ?? false;
  bool hasRememberMeChofer() => _rememberMeChofer != null;

  // "Iscreating_Chofer" field.
  bool? _iscreatingChofer;
  bool get iscreatingChofer => _iscreatingChofer ?? false;
  bool hasIscreatingChofer() => _iscreatingChofer != null;

  // "Iscreating_Pasajero" field.
  bool? _iscreatingPasajero;
  bool get iscreatingPasajero => _iscreatingPasajero ?? false;
  bool hasIscreatingPasajero() => _iscreatingPasajero != null;

  // "Choferes_Notificacion" field.
  List<String>? _choferesNotificacion;
  List<String> get choferesNotificacion => _choferesNotificacion ?? const [];
  bool hasChoferesNotificacion() => _choferesNotificacion != null;

  // "isActive" field.
  bool? _isActive;
  bool get isActive => _isActive ?? false;
  bool hasIsActive() => _isActive != null;

  // "lastActiveAt" field.
  DateTime? _lastActiveAt;
  DateTime? get lastActiveAt => _lastActiveAt;
  bool hasLastActiveAt() => _lastActiveAt != null;

  // "LastLoginMethod_Chofer" field.
  String? _lastLoginMethodChofer;
  String get lastLoginMethodChofer => _lastLoginMethodChofer ?? '';
  bool hasLastLoginMethodChofer() => _lastLoginMethodChofer != null;

  // "LastLoginMethod_Pasajero" field.
  String? _lastLoginMethodPasajero;
  String get lastLoginMethodPasajero => _lastLoginMethodPasajero ?? '';
  bool hasLastLoginMethodPasajero() => _lastLoginMethodPasajero != null;

  // "Recurdame_chofer" field.
  bool? _recurdameChofer;
  bool get recurdameChofer => _recurdameChofer ?? false;
  bool hasRecurdameChofer() => _recurdameChofer != null;

  // "IsPhotoUploaded" field.
  bool? _isPhotoUploaded;
  bool get isPhotoUploaded => _isPhotoUploaded ?? false;
  bool hasIsPhotoUploaded() => _isPhotoUploaded != null;

  // "IsPhotoUploadedRegistration" field.
  bool? _isPhotoUploadedRegistration;
  bool get isPhotoUploadedRegistration => _isPhotoUploadedRegistration ?? false;
  bool hasIsPhotoUploadedRegistration() => _isPhotoUploadedRegistration != null;

  // "IsPhotoUploadedCedula" field.
  bool? _isPhotoUploadedCedula;
  bool get isPhotoUploadedCedula => _isPhotoUploadedCedula ?? false;
  bool hasIsPhotoUploadedCedula() => _isPhotoUploadedCedula != null;

  // "WhatsAppContactInitiated" field.
  bool? _whatsAppContactInitiated;
  bool get whatsAppContactInitiated => _whatsAppContactInitiated ?? false;
  bool hasWhatsAppContactInitiated() => _whatsAppContactInitiated != null;

  // "User_Role" field.
  String? _userRole;
  String get userRole => _userRole ?? '';
  bool hasUserRole() => _userRole != null;

  // "is_claimed" field.
  bool? _isClaimed;
  bool get isClaimed => _isClaimed ?? false;
  bool hasIsClaimed() => _isClaimed != null;

  // "FCMToken" field.
  String? _fCMToken;
  String get fCMToken => _fCMToken ?? '';
  bool hasFCMToken() => _fCMToken != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _pasajeroNombre = snapshotData['Pasajero_nombre'] as String?;
    _pasajeroCedulaNumero = snapshotData['Pasajero_Cedula_Numero'] as String?;
    _pasajeroTelefono = snapshotData['Pasajero_Telefono'] as String?;
    _pasajeroPerfilFoto = snapshotData['Pasajero_Perfil_Foto'] as String?;
    _pasajeroCedulaFrente = snapshotData['Pasajero_Cedula_Frente'] as String?;
    _pasjeroCedulaAlrevez = snapshotData['Pasjero_Cedula_Alrevez'] as String?;
    _choferNombre = snapshotData['Chofer_Nombre'] as String?;
    _choferLicencia = snapshotData['chofer_Licencia'] as String?;
    _choferPlaca = snapshotData['chofer_Placa'] as String?;
    _choferTelefono = snapshotData['chofer_telefono'] as String?;
    _typoDeVehiculo = snapshotData['Typo_De_Vehiculo'] as String?;
    _colorDeVehiculo = snapshotData['Color_De_Vehiculo'] as String?;
    _registroVehiculo = snapshotData['Registro_Vehiculo'] as String?;
    _choferPerfilFoto = snapshotData['Chofer_Perfil_Foto'] as String?;
    _choferLicenciaFotoFrente =
        snapshotData['Chofer_Licencia_Foto_Frente'] as String?;
    _choferLicenciaFotoAlrevez =
        snapshotData['Chofer_Licencia_Foto_Alrevez'] as String?;
    _choferRegistroFotoFrente =
        snapshotData['Chofer_Registro_Foto_Frente'] as String?;
    _choferRegistroFotoAlrevez =
        snapshotData['Chofer_Registro_Foto_Alrevez'] as String?;
    _pasajeroUbicacion = snapshotData['Pasajero_Ubicacion'] as LatLng?;
    _choferUbicacion = snapshotData['Chofer_Ubicacion'] as LatLng?;
    _lastloginactChofer = snapshotData['lastloginact_Chofer'] as DateTime?;
    _lastloginactPasajero = snapshotData['lastloginact_Pasajero'] as DateTime?;
    _choferLogoutTime = snapshotData['Chofer_LogoutTime'] as DateTime?;
    _pasajeroLogoutTime = snapshotData['Pasajero_LogoutTime'] as DateTime?;
    _isLoggedIntruefalse = snapshotData['isLoggedIntruefalse'] as bool?;
    _choferLastActivity = snapshotData['Chofer_LastActivity'] as DateTime?;
    _isSessionExpiredChofer = snapshotData['IsSessionExpired_Chofer'] as bool?;
    _isSessionExpiredPasajero =
        snapshotData['IsSessionExpired_Pasajero'] as bool?;
    _pasajeroLastActivity = snapshotData['Pasajero_LastActivity'] as DateTime?;
    _isloggedInChofer = snapshotData['isloggedIn_Chofer'] as bool?;
    _lastActiveChofer = snapshotData['lastActive_Chofer'] as DateTime?;
    _foto = snapshotData['Foto'] as String?;
    _marcaDeVehiculo = snapshotData['MarcaDeVehiculo'] as String?;
    _modeloDeVehiculo = snapshotData['ModeloDeVehiculo'] as String?;
    _pasajeroIsLoggedIn = snapshotData['Pasajero_IsLoggedIn'] as bool?;
    _activated = snapshotData['Activated'] as bool?;
    _carroPrivado = snapshotData['Carro_Privado'] as bool?;
    _blockedPasajero = snapshotData['Blocked_Pasajero'] as bool?;
    _blockedChofer = snapshotData['Blocked_Chofer'] as bool?;
    _diaChoferBlocqueado = snapshotData['Dia_Chofer_Blocqueado'] as DateTime?;
    _diaPasajeroBlocqueado =
        snapshotData['Dia_Pasajero_Blocqueado'] as DateTime?;
    _blocqueadorDeChofer = snapshotData['Blocqueador_de_chofer'] as String?;
    _blocqueadorDePasajero = snapshotData['Blocqueador_de_Pasajero'] as String?;
    _transportePreferido = snapshotData['TransportePreferido'] as String?;
    _pasajeroIsActive = snapshotData['Pasajero_IsActive'] as bool?;
    _sessionExpriresAt = snapshotData['sessionExpriresAt'] as DateTime?;
    _destino = snapshotData['Destino'] as String?;
    _destinoHistoria = getDataList(snapshotData['Destino_Historia']);
    _ridePIN = snapshotData['ridePIN'] as String?;
    _codicoEspecialPasajero =
        snapshotData['Codico_Especial_Pasajero'] as String?;
    _codicoEspecialChoferes =
        snapshotData['Codico_Especial_Choferes'] as String?;
    _choferMiembroPagado = snapshotData['Chofer_MiembroPagado'] as String?;
    _rememberMeChofer = snapshotData['RememberMe_Chofer'] as bool?;
    _iscreatingChofer = snapshotData['Iscreating_Chofer'] as bool?;
    _iscreatingPasajero = snapshotData['Iscreating_Pasajero'] as bool?;
    _choferesNotificacion = getDataList(snapshotData['Choferes_Notificacion']);
    _isActive = snapshotData['isActive'] as bool?;
    _lastActiveAt = snapshotData['lastActiveAt'] as DateTime?;
    _lastLoginMethodChofer = snapshotData['LastLoginMethod_Chofer'] as String?;
    _lastLoginMethodPasajero =
        snapshotData['LastLoginMethod_Pasajero'] as String?;
    _recurdameChofer = snapshotData['Recurdame_chofer'] as bool?;
    _isPhotoUploaded = snapshotData['IsPhotoUploaded'] as bool?;
    _isPhotoUploadedRegistration =
        snapshotData['IsPhotoUploadedRegistration'] as bool?;
    _isPhotoUploadedCedula = snapshotData['IsPhotoUploadedCedula'] as bool?;
    _whatsAppContactInitiated =
        snapshotData['WhatsAppContactInitiated'] as bool?;
    _userRole = snapshotData['User_Role'] as String?;
    _isClaimed = snapshotData['is_claimed'] as bool?;
    _fCMToken = snapshotData['FCMToken'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('joju_users');

  static Stream<JojuUsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => JojuUsersRecord.fromSnapshot(s));

  static Future<JojuUsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => JojuUsersRecord.fromSnapshot(s));

  static JojuUsersRecord fromSnapshot(DocumentSnapshot snapshot) =>
      JojuUsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static JojuUsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      JojuUsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'JojuUsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is JojuUsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createJojuUsersRecordData({
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  String? pasajeroNombre,
  String? pasajeroCedulaNumero,
  String? pasajeroTelefono,
  String? pasajeroPerfilFoto,
  String? pasajeroCedulaFrente,
  String? pasjeroCedulaAlrevez,
  String? choferNombre,
  String? choferLicencia,
  String? choferPlaca,
  String? choferTelefono,
  String? typoDeVehiculo,
  String? colorDeVehiculo,
  String? registroVehiculo,
  String? choferPerfilFoto,
  String? choferLicenciaFotoFrente,
  String? choferLicenciaFotoAlrevez,
  String? choferRegistroFotoFrente,
  String? choferRegistroFotoAlrevez,
  LatLng? pasajeroUbicacion,
  LatLng? choferUbicacion,
  DateTime? lastloginactChofer,
  DateTime? lastloginactPasajero,
  DateTime? choferLogoutTime,
  DateTime? pasajeroLogoutTime,
  bool? isLoggedIntruefalse,
  DateTime? choferLastActivity,
  bool? isSessionExpiredChofer,
  bool? isSessionExpiredPasajero,
  DateTime? pasajeroLastActivity,
  bool? isloggedInChofer,
  DateTime? lastActiveChofer,
  String? foto,
  String? marcaDeVehiculo,
  String? modeloDeVehiculo,
  bool? pasajeroIsLoggedIn,
  bool? activated,
  bool? carroPrivado,
  bool? blockedPasajero,
  bool? blockedChofer,
  DateTime? diaChoferBlocqueado,
  DateTime? diaPasajeroBlocqueado,
  String? blocqueadorDeChofer,
  String? blocqueadorDePasajero,
  String? transportePreferido,
  bool? pasajeroIsActive,
  DateTime? sessionExpriresAt,
  String? destino,
  String? ridePIN,
  String? codicoEspecialPasajero,
  String? codicoEspecialChoferes,
  String? choferMiembroPagado,
  bool? rememberMeChofer,
  bool? iscreatingChofer,
  bool? iscreatingPasajero,
  bool? isActive,
  DateTime? lastActiveAt,
  String? lastLoginMethodChofer,
  String? lastLoginMethodPasajero,
  bool? recurdameChofer,
  bool? isPhotoUploaded,
  bool? isPhotoUploadedRegistration,
  bool? isPhotoUploadedCedula,
  bool? whatsAppContactInitiated,
  String? userRole,
  bool? isClaimed,
  String? fCMToken,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'Pasajero_nombre': pasajeroNombre,
      'Pasajero_Cedula_Numero': pasajeroCedulaNumero,
      'Pasajero_Telefono': pasajeroTelefono,
      'Pasajero_Perfil_Foto': pasajeroPerfilFoto,
      'Pasajero_Cedula_Frente': pasajeroCedulaFrente,
      'Pasjero_Cedula_Alrevez': pasjeroCedulaAlrevez,
      'Chofer_Nombre': choferNombre,
      'chofer_Licencia': choferLicencia,
      'chofer_Placa': choferPlaca,
      'chofer_telefono': choferTelefono,
      'Typo_De_Vehiculo': typoDeVehiculo,
      'Color_De_Vehiculo': colorDeVehiculo,
      'Registro_Vehiculo': registroVehiculo,
      'Chofer_Perfil_Foto': choferPerfilFoto,
      'Chofer_Licencia_Foto_Frente': choferLicenciaFotoFrente,
      'Chofer_Licencia_Foto_Alrevez': choferLicenciaFotoAlrevez,
      'Chofer_Registro_Foto_Frente': choferRegistroFotoFrente,
      'Chofer_Registro_Foto_Alrevez': choferRegistroFotoAlrevez,
      'Pasajero_Ubicacion': pasajeroUbicacion,
      'Chofer_Ubicacion': choferUbicacion,
      'lastloginact_Chofer': lastloginactChofer,
      'lastloginact_Pasajero': lastloginactPasajero,
      'Chofer_LogoutTime': choferLogoutTime,
      'Pasajero_LogoutTime': pasajeroLogoutTime,
      'isLoggedIntruefalse': isLoggedIntruefalse,
      'Chofer_LastActivity': choferLastActivity,
      'IsSessionExpired_Chofer': isSessionExpiredChofer,
      'IsSessionExpired_Pasajero': isSessionExpiredPasajero,
      'Pasajero_LastActivity': pasajeroLastActivity,
      'isloggedIn_Chofer': isloggedInChofer,
      'lastActive_Chofer': lastActiveChofer,
      'Foto': foto,
      'MarcaDeVehiculo': marcaDeVehiculo,
      'ModeloDeVehiculo': modeloDeVehiculo,
      'Pasajero_IsLoggedIn': pasajeroIsLoggedIn,
      'Activated': activated,
      'Carro_Privado': carroPrivado,
      'Blocked_Pasajero': blockedPasajero,
      'Blocked_Chofer': blockedChofer,
      'Dia_Chofer_Blocqueado': diaChoferBlocqueado,
      'Dia_Pasajero_Blocqueado': diaPasajeroBlocqueado,
      'Blocqueador_de_chofer': blocqueadorDeChofer,
      'Blocqueador_de_Pasajero': blocqueadorDePasajero,
      'TransportePreferido': transportePreferido,
      'Pasajero_IsActive': pasajeroIsActive,
      'sessionExpriresAt': sessionExpriresAt,
      'Destino': destino,
      'ridePIN': ridePIN,
      'Codico_Especial_Pasajero': codicoEspecialPasajero,
      'Codico_Especial_Choferes': codicoEspecialChoferes,
      'Chofer_MiembroPagado': choferMiembroPagado,
      'RememberMe_Chofer': rememberMeChofer,
      'Iscreating_Chofer': iscreatingChofer,
      'Iscreating_Pasajero': iscreatingPasajero,
      'isActive': isActive,
      'lastActiveAt': lastActiveAt,
      'LastLoginMethod_Chofer': lastLoginMethodChofer,
      'LastLoginMethod_Pasajero': lastLoginMethodPasajero,
      'Recurdame_chofer': recurdameChofer,
      'IsPhotoUploaded': isPhotoUploaded,
      'IsPhotoUploadedRegistration': isPhotoUploadedRegistration,
      'IsPhotoUploadedCedula': isPhotoUploadedCedula,
      'WhatsAppContactInitiated': whatsAppContactInitiated,
      'User_Role': userRole,
      'is_claimed': isClaimed,
      'FCMToken': fCMToken,
    }.withoutNulls,
  );

  return firestoreData;
}

class JojuUsersRecordDocumentEquality implements Equality<JojuUsersRecord> {
  const JojuUsersRecordDocumentEquality();

  @override
  bool equals(JojuUsersRecord? e1, JojuUsersRecord? e2) {
    const listEquality = ListEquality();
    return e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.pasajeroNombre == e2?.pasajeroNombre &&
        e1?.pasajeroCedulaNumero == e2?.pasajeroCedulaNumero &&
        e1?.pasajeroTelefono == e2?.pasajeroTelefono &&
        e1?.pasajeroPerfilFoto == e2?.pasajeroPerfilFoto &&
        e1?.pasajeroCedulaFrente == e2?.pasajeroCedulaFrente &&
        e1?.pasjeroCedulaAlrevez == e2?.pasjeroCedulaAlrevez &&
        e1?.choferNombre == e2?.choferNombre &&
        e1?.choferLicencia == e2?.choferLicencia &&
        e1?.choferPlaca == e2?.choferPlaca &&
        e1?.choferTelefono == e2?.choferTelefono &&
        e1?.typoDeVehiculo == e2?.typoDeVehiculo &&
        e1?.colorDeVehiculo == e2?.colorDeVehiculo &&
        e1?.registroVehiculo == e2?.registroVehiculo &&
        e1?.choferPerfilFoto == e2?.choferPerfilFoto &&
        e1?.choferLicenciaFotoFrente == e2?.choferLicenciaFotoFrente &&
        e1?.choferLicenciaFotoAlrevez == e2?.choferLicenciaFotoAlrevez &&
        e1?.choferRegistroFotoFrente == e2?.choferRegistroFotoFrente &&
        e1?.choferRegistroFotoAlrevez == e2?.choferRegistroFotoAlrevez &&
        e1?.pasajeroUbicacion == e2?.pasajeroUbicacion &&
        e1?.choferUbicacion == e2?.choferUbicacion &&
        e1?.lastloginactChofer == e2?.lastloginactChofer &&
        e1?.lastloginactPasajero == e2?.lastloginactPasajero &&
        e1?.choferLogoutTime == e2?.choferLogoutTime &&
        e1?.pasajeroLogoutTime == e2?.pasajeroLogoutTime &&
        e1?.isLoggedIntruefalse == e2?.isLoggedIntruefalse &&
        e1?.choferLastActivity == e2?.choferLastActivity &&
        e1?.isSessionExpiredChofer == e2?.isSessionExpiredChofer &&
        e1?.isSessionExpiredPasajero == e2?.isSessionExpiredPasajero &&
        e1?.pasajeroLastActivity == e2?.pasajeroLastActivity &&
        e1?.isloggedInChofer == e2?.isloggedInChofer &&
        e1?.lastActiveChofer == e2?.lastActiveChofer &&
        e1?.foto == e2?.foto &&
        e1?.marcaDeVehiculo == e2?.marcaDeVehiculo &&
        e1?.modeloDeVehiculo == e2?.modeloDeVehiculo &&
        e1?.pasajeroIsLoggedIn == e2?.pasajeroIsLoggedIn &&
        e1?.activated == e2?.activated &&
        e1?.carroPrivado == e2?.carroPrivado &&
        e1?.blockedPasajero == e2?.blockedPasajero &&
        e1?.blockedChofer == e2?.blockedChofer &&
        e1?.diaChoferBlocqueado == e2?.diaChoferBlocqueado &&
        e1?.diaPasajeroBlocqueado == e2?.diaPasajeroBlocqueado &&
        e1?.blocqueadorDeChofer == e2?.blocqueadorDeChofer &&
        e1?.blocqueadorDePasajero == e2?.blocqueadorDePasajero &&
        e1?.transportePreferido == e2?.transportePreferido &&
        e1?.pasajeroIsActive == e2?.pasajeroIsActive &&
        e1?.sessionExpriresAt == e2?.sessionExpriresAt &&
        e1?.destino == e2?.destino &&
        listEquality.equals(e1?.destinoHistoria, e2?.destinoHistoria) &&
        e1?.ridePIN == e2?.ridePIN &&
        e1?.codicoEspecialPasajero == e2?.codicoEspecialPasajero &&
        e1?.codicoEspecialChoferes == e2?.codicoEspecialChoferes &&
        e1?.choferMiembroPagado == e2?.choferMiembroPagado &&
        e1?.rememberMeChofer == e2?.rememberMeChofer &&
        e1?.iscreatingChofer == e2?.iscreatingChofer &&
        e1?.iscreatingPasajero == e2?.iscreatingPasajero &&
        listEquality.equals(
            e1?.choferesNotificacion, e2?.choferesNotificacion) &&
        e1?.isActive == e2?.isActive &&
        e1?.lastActiveAt == e2?.lastActiveAt &&
        e1?.lastLoginMethodChofer == e2?.lastLoginMethodChofer &&
        e1?.lastLoginMethodPasajero == e2?.lastLoginMethodPasajero &&
        e1?.recurdameChofer == e2?.recurdameChofer &&
        e1?.isPhotoUploaded == e2?.isPhotoUploaded &&
        e1?.isPhotoUploadedRegistration == e2?.isPhotoUploadedRegistration &&
        e1?.isPhotoUploadedCedula == e2?.isPhotoUploadedCedula &&
        e1?.whatsAppContactInitiated == e2?.whatsAppContactInitiated &&
        e1?.userRole == e2?.userRole &&
        e1?.isClaimed == e2?.isClaimed &&
        e1?.fCMToken == e2?.fCMToken;
  }

  @override
  int hash(JojuUsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.pasajeroNombre,
        e?.pasajeroCedulaNumero,
        e?.pasajeroTelefono,
        e?.pasajeroPerfilFoto,
        e?.pasajeroCedulaFrente,
        e?.pasjeroCedulaAlrevez,
        e?.choferNombre,
        e?.choferLicencia,
        e?.choferPlaca,
        e?.choferTelefono,
        e?.typoDeVehiculo,
        e?.colorDeVehiculo,
        e?.registroVehiculo,
        e?.choferPerfilFoto,
        e?.choferLicenciaFotoFrente,
        e?.choferLicenciaFotoAlrevez,
        e?.choferRegistroFotoFrente,
        e?.choferRegistroFotoAlrevez,
        e?.pasajeroUbicacion,
        e?.choferUbicacion,
        e?.lastloginactChofer,
        e?.lastloginactPasajero,
        e?.choferLogoutTime,
        e?.pasajeroLogoutTime,
        e?.isLoggedIntruefalse,
        e?.choferLastActivity,
        e?.isSessionExpiredChofer,
        e?.isSessionExpiredPasajero,
        e?.pasajeroLastActivity,
        e?.isloggedInChofer,
        e?.lastActiveChofer,
        e?.foto,
        e?.marcaDeVehiculo,
        e?.modeloDeVehiculo,
        e?.pasajeroIsLoggedIn,
        e?.activated,
        e?.carroPrivado,
        e?.blockedPasajero,
        e?.blockedChofer,
        e?.diaChoferBlocqueado,
        e?.diaPasajeroBlocqueado,
        e?.blocqueadorDeChofer,
        e?.blocqueadorDePasajero,
        e?.transportePreferido,
        e?.pasajeroIsActive,
        e?.sessionExpriresAt,
        e?.destino,
        e?.destinoHistoria,
        e?.ridePIN,
        e?.codicoEspecialPasajero,
        e?.codicoEspecialChoferes,
        e?.choferMiembroPagado,
        e?.rememberMeChofer,
        e?.iscreatingChofer,
        e?.iscreatingPasajero,
        e?.choferesNotificacion,
        e?.isActive,
        e?.lastActiveAt,
        e?.lastLoginMethodChofer,
        e?.lastLoginMethodPasajero,
        e?.recurdameChofer,
        e?.isPhotoUploaded,
        e?.isPhotoUploadedRegistration,
        e?.isPhotoUploadedCedula,
        e?.whatsAppContactInitiated,
        e?.userRole,
        e?.isClaimed,
        e?.fCMToken
      ]);

  @override
  bool isValidKey(Object? o) => o is JojuUsersRecord;
}
