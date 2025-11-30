import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/ubi_marker_pasajero_widget.dart';
import '/flutter_flow/flutter_flow_ad_banner.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/instant_timer.dart';
import 'dart:async';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/admob_util.dart' as admob;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'pasajero_ubicacion_model.dart';
export 'pasajero_ubicacion_model.dart';

class PasajeroUbicacionWidget extends StatefulWidget {
  const PasajeroUbicacionWidget({super.key});

  static String routeName = 'pasajeroUbicacion';
  static String routePath = '/pasajeroUbicacion';

  @override
  State<PasajeroUbicacionWidget> createState() =>
      _PasajeroUbicacionWidgetState();
}

class _PasajeroUbicacionWidgetState extends State<PasajeroUbicacionWidget> {
  late PasajeroUbicacionModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng? currentUserLocationValue;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PasajeroUbicacionModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      currentUserLocationValue =
          await getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0));
      await Future.delayed(
        Duration(
          milliseconds: 2000,
        ),
      );
      unawaited(
        () async {
          await currentUserReference!.update(createJojuUsersRecordData(
            lastActiveChofer: getCurrentTimestamp,
            isLoggedIntruefalse: true,
            isSessionExpiredChofer: false,
            isloggedInChofer: true,
            choferUbicacion: currentUserLocationValue,
            choferLastActivity: getCurrentTimestamp,
          ));
        }(),
      );
      await actions.startSessionTimer(
        context,
        25,
      );
      _model.instantTimer = InstantTimer.periodic(
        duration: Duration(milliseconds: 360000),
        callback: (timer) async {
          currentUserLocationValue =
              await getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0));

          await currentUserReference!.update(createJojuUsersRecordData(
            choferUbicacion: currentUserLocationValue,
          ));
        },
        startImmediately: true,
      );
    });

    getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0), cached: true)
        .then((loc) => safeSetState(() => currentUserLocationValue = loc));
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (currentUserLocationValue == null) {
      return Container(
        color: FlutterFlowTheme.of(context).primaryBackground,
        child: Center(
          child: SizedBox(
            width: 50.0,
            height: 50.0,
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(
                FlutterFlowTheme.of(context).primary,
              ),
            ),
          ),
        ),
      );
    }

    return PopScope(
      canPop: false,
      child: Scaffold(
        key: scaffoldKey,
        resizeToAvoidBottomInset: false,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Stack(
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 20.0),
              child: Stack(
                children: [
                  Stack(
                    children: [],
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Container(
                        height: 150.0,
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                        ),
                        child: FlutterFlowAdBanner(
                          height: 150.0,
                          showsTestAd: false,
                          androidAdUnitID:
                              'ca-app-pub-4262461075915717/1796283736',
                        ),
                      ),
                      Expanded(
                        child: StreamBuilder<List<JojuUsersRecord>>(
                          stream: queryJojuUsersRecord(
                            queryBuilder: (jojuUsersRecord) => jojuUsersRecord
                                .where(
                                  'Pasajero_IsLoggedIn',
                                  isEqualTo: true,
                                )
                                .orderBy('Pasajero_Ubicacion'),
                            limit: 50,
                          ),
                          builder: (context, snapshot) {
                            // Customize what your widget looks like when it's loading.
                            if (!snapshot.hasData) {
                              return Image.asset(
                                'projects/jo-ju-su0x4b/assets/lw4yfvs9zty5/JoJu_Splash.jpg',
                              );
                            }
                            List<JojuUsersRecord> googleMapJojuUsersRecordList =
                                snapshot.data!;

                            return FlutterFlowGoogleMap(
                              controller: _model.googleMapsController,
                              onCameraIdle: (latLng) => safeSetState(
                                  () => _model.googleMapsCenter = latLng),
                              initialLocation: _model.googleMapsCenter ??=
                                  currentUserLocationValue!,
                              markers: googleMapJojuUsersRecordList
                                  .map(
                                    (marker) => FlutterFlowMarker(
                                      marker.reference.path,
                                      marker.pasajeroUbicacion!,
                                      () async {
                                        if (marker.isClaimed == true) {
                                          await showDialog(
                                            context: context,
                                            builder: (alertDialogContext) {
                                              return WebViewAware(
                                                child: AlertDialog(
                                                  title:
                                                      Text('Pasajero Ocupado'),
                                                  content: Text(
                                                      'Parece  que este pasajero ya esta hablando con otro  Chofer. Intente otra vez en unos momentos o  de clic en otro pasajero.'),
                                                  actions: [
                                                    TextButton(
                                                      onPressed: () =>
                                                          Navigator.pop(
                                                              alertDialogContext),
                                                      child: Text('Ok'),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            },
                                          );
                                          return;
                                        } else {
                                          await googleMapJojuUsersRecordList
                                              .firstOrNull!.reference
                                              .update(createJojuUsersRecordData(
                                            isClaimed: true,
                                            pasajeroIsLoggedIn: false,
                                          ));
                                        }

                                        await showModalBottomSheet(
                                          isScrollControlled: true,
                                          backgroundColor: Colors.transparent,
                                          context: context,
                                          builder: (context) {
                                            return WebViewAware(
                                              child: Padding(
                                                padding:
                                                    MediaQuery.viewInsetsOf(
                                                        context),
                                                child: UbiMarkerPasajeroWidget(
                                                  onMarkerPaName: marker,
                                                  onMarkerPaTelefono: marker,
                                                  onMarkerPreferido: marker,
                                                  onMarkerDestino: marker,
                                                  onMarkerUbicacion: marker,
                                                  onMarkerLastActive: marker,
                                                  onMarkerCedula: marker,
                                                  onMarkerPin: marker,
                                                  onMarkerPerfilFoto: marker,
                                                  onMarkerIsLoggedIn: false,
                                                  onMarkerUID: marker,
                                                  onMarkerWhatsApp: valueOrDefault<
                                                          bool>(
                                                      currentUserDocument
                                                          ?.whatsAppContactInitiated,
                                                      false),
                                                  onMarkerTimerEnd: marker,
                                                  timeLimitSeconds: 20,
                                                ),
                                              ),
                                            );
                                          },
                                        ).then((value) => safeSetState(() {}));

                                        unawaited(
                                          () async {
                                            await showDialog(
                                              context: context,
                                              builder: (alertDialogContext) {
                                                return WebViewAware(
                                                  child: AlertDialog(
                                                    title: Text(
                                                        'Pasajero Disponible'),
                                                    content: Text(
                                                        'Otros Choferes podran comunicarse con este pasajero.'),
                                                    actions: [
                                                      TextButton(
                                                        onPressed: () =>
                                                            Navigator.pop(
                                                                alertDialogContext),
                                                        child: Text('Ok'),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              },
                                            );
                                          }(),
                                        );

                                        await googleMapJojuUsersRecordList
                                            .firstOrNull!.reference
                                            .update(createJojuUsersRecordData(
                                          isClaimed: false,
                                          pasajeroIsLoggedIn: true,
                                        ));
                                      },
                                    ),
                                  )
                                  .toList(),
                              markerColor: GoogleMarkerColor.orange,
                              mapType: MapType.normal,
                              style: GoogleMapStyle.standard,
                              initialZoom: 15.0,
                              allowInteraction: true,
                              allowZoom: true,
                              showZoomControls: true,
                              showLocation: true,
                              showCompass: false,
                              showMapToolbar: false,
                              showTraffic: true,
                              centerMapOnMarkerTap: true,
                              mapTakesGesturePreference: false,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  Align(
                    alignment: AlignmentDirectional(0.0, 0.85),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              if (valueOrDefault(
                                          currentUserDocument?.choferNombre,
                                          '') !=
                                      '') {
                                context.pushNamed(ChoferHomeWidget.routeName);

                                return;
                              } else {
                                return;
                              }
                            },
                            child: Icon(
                              Icons.house_sharp,
                              color: Color(0xFFFFF800),
                              size: 50.0,
                            ),
                          ),
                          InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              var _shouldSetState = false;
                              if (valueOrDefault(
                                          currentUserDocument?.choferNombre,
                                          '') !=
                                      '') {
                                admob.loadInterstitialAd(
                                  "",
                                  "ca-app-pub-4262461075915717/8529646184",
                                  false,
                                );

                                _model.interstitialAdSuccess =
                                    await admob.showInterstitialAd();

                                _shouldSetState = true;

                                context
                                    .pushNamed(PasajerocercaWidget.routeName);

                                if (_shouldSetState) safeSetState(() {});
                                return;
                              } else {
                                context.pushNamed(ChoferCercaWidget.routeName);

                                if (_shouldSetState) safeSetState(() {});
                                return;
                              }

                              if (_shouldSetState) safeSetState(() {});
                            },
                            child: Icon(
                              Icons.emoji_people,
                              color: Color(0xFFFFB700),
                              size: 50.0,
                            ),
                          ),
                          InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              await currentUserReference!
                                  .update(createJojuUsersRecordData(
                                choferLogoutTime: getCurrentTimestamp,
                                isLoggedIntruefalse: false,
                                choferLastActivity: getCurrentTimestamp,
                                isSessionExpiredChofer: true,
                                isloggedInChofer: false,
                                lastActiveChofer: getCurrentTimestamp,
                              ));
                              GoRouter.of(context).prepareAuthEvent();
                              await authManager.signOut();
                              GoRouter.of(context).clearRedirectLocation();

                              context.goNamedAuth(
                                WelcomeWidget.routeName,
                                context.mounted,
                                extra: <String, dynamic>{
                                  kTransitionInfoKey: TransitionInfo(
                                    hasTransition: true,
                                    transitionType: PageTransitionType.fade,
                                    duration: Duration(milliseconds: 0),
                                  ),
                                },
                              );
                            },
                            child: Icon(
                              Icons.logout,
                              color: Color(0xFFFE0404),
                              size: 50.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
