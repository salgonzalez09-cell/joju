import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/ubi_marker_chofer_widget.dart';
import '/flutter_flow/flutter_flow_ad_banner.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/instant_timer.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/admob_util.dart' as admob;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'choferubicacion_model.dart';
export 'choferubicacion_model.dart';

class ChoferubicacionWidget extends StatefulWidget {
  const ChoferubicacionWidget({super.key});

  static String routeName = 'choferubicacion';
  static String routePath = '/choferubicacion';

  @override
  State<ChoferubicacionWidget> createState() => _ChoferubicacionWidgetState();
}

class _ChoferubicacionWidgetState extends State<ChoferubicacionWidget> {
  late ChoferubicacionModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng? currentUserLocationValue;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChoferubicacionModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      currentUserLocationValue =
          await getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0));
      await actions.startSessionTimerPasajero(
        context,
        7,
      );
      _model.instantTimer = InstantTimer.periodic(
        duration: Duration(milliseconds: 180000),
        callback: (timer) async {
          currentUserLocationValue =
              await getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0));

          await currentUserReference!.update(createJojuUsersRecordData(
            pasajeroUbicacion: currentUserLocationValue,
            lastActiveAt: getCurrentTimestamp,
          ));
        },
        startImmediately: true,
      );
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        key: scaffoldKey,
        resizeToAvoidBottomInset: false,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 20.0),
          child: Stack(
            children: [
              Stack(
                children: [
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
                              'ca-app-pub-4262461075915717/9123668472',
                        ),
                      ),
                      Expanded(
                        child: AuthUserStreamWidget(
                          builder: (context) =>
                              StreamBuilder<List<JojuUsersRecord>>(
                            stream: queryJojuUsersRecord(
                              queryBuilder: (jojuUsersRecord) => jojuUsersRecord
                                  .where(
                                    'isloggedIn_Chofer',
                                    isEqualTo: true,
                                  )
                                  .orderBy('Chofer_Ubicacion'),
                            ),
                            builder: (context, snapshot) {
                              // Customize what your widget looks like when it's loading.
                              if (!snapshot.hasData) {
                                return Center(
                                  child: SizedBox(
                                    width: 50.0,
                                    height: 50.0,
                                    child: CircularProgressIndicator(
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        FlutterFlowTheme.of(context).primary,
                                      ),
                                    ),
                                  ),
                                );
                              }
                              List<JojuUsersRecord>
                                  googleMapJojuUsersRecordList = snapshot.data!;

                              return FlutterFlowGoogleMap(
                                controller: _model.googleMapsController,
                                onCameraIdle: (latLng) =>
                                    _model.googleMapsCenter = latLng,
                                initialLocation: _model.googleMapsCenter ??=
                                    currentUserDocument!.choferUbicacion!,
                                markers: googleMapJojuUsersRecordList
                                    .map(
                                      (marker) => FlutterFlowMarker(
                                        marker.reference.path,
                                        marker.pasajeroUbicacion!,
                                        () async {
                                          await showModalBottomSheet(
                                            isScrollControlled: true,
                                            backgroundColor: Colors.transparent,
                                            enableDrag: false,
                                            context: context,
                                            builder: (context) {
                                              return WebViewAware(
                                                child: Padding(
                                                  padding:
                                                      MediaQuery.viewInsetsOf(
                                                          context),
                                                  child: UbiMarkerChoferWidget(
                                                    choferNombre: marker,
                                                    choferfotoMarker: marker,
                                                    choferTipoMarker: marker,
                                                    choferPlacaMarker: marker,
                                                    choferMarcaDeVehiculoMarker:
                                                        marker,
                                                    choferModeloMarker: marker,
                                                    choferColoVehiculoMarker:
                                                        marker,
                                                    choferTelefonoMarker:
                                                        marker,
                                                    choferLastActiveMarker:
                                                        marker,
                                                    choferUbicacionMarker:
                                                        marker,
                                                  ),
                                                ),
                                              );
                                            },
                                          ).then(
                                              (value) => safeSetState(() {}));
                                        },
                                      ),
                                    )
                                    .toList(),
                                markerColor: GoogleMarkerColor.yellow,
                                mapType: MapType.normal,
                                style: GoogleMapStyle.standard,
                                initialZoom: 14.0,
                                allowInteraction: true,
                                allowZoom: true,
                                showZoomControls: true,
                                showLocation: true,
                                showCompass: false,
                                showMapToolbar: false,
                                showTraffic: false,
                                centerMapOnMarkerTap: true,
                                mapTakesGesturePreference: false,
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  Align(
                    alignment: AlignmentDirectional(0.0, 0.84),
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
                                          currentUserDocument?.pasajeroNombre,
                                          '') !=
                                      '') {
                                context.pushNamed(PasajeroHomeWidget.routeName);

                                await currentUserReference!
                                    .update(createJojuUsersRecordData(
                                  pasajeroLastActivity: getCurrentTimestamp,
                                  pasajeroIsLoggedIn: true,
                                ));
                                return;
                              } else {
                                context.pushNamed(ChoferHomeWidget.routeName);

                                return;
                              }
                            },
                            child: Icon(
                              Icons.house,
                              color: Color(0xFFFFB100),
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
                                          currentUserDocument?.pasajeroNombre,
                                          '') !=
                                      '') {
                                await currentUserReference!
                                    .update(createJojuUsersRecordData(
                                  pasajeroLastActivity: getCurrentTimestamp,
                                  pasajeroIsLoggedIn: true,
                                ));

                                admob.loadInterstitialAd(
                                  "",
                                  "ca-app-pub-4262461075915717/2922096283",
                                  false,
                                );

                                _model.interstitialAdSuccess =
                                    await admob.showInterstitialAd();

                                _shouldSetState = true;

                                context.pushNamed(ChoferCercaWidget.routeName);

                                if (_shouldSetState) safeSetState(() {});
                                return;
                              } else {
                                context
                                    .pushNamed(PasajerocercaWidget.routeName);

                                if (_shouldSetState) safeSetState(() {});
                                return;
                              }

                              if (_shouldSetState) safeSetState(() {});
                            },
                            child: Icon(
                              Icons.directions_car,
                              color: Color(0xFFFFFB00),
                              size: 50.0,
                            ),
                          ),
                          InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              if (valueOrDefault(
                                      currentUserDocument?.pasajeroNombre,
                                      '') ==
                                  valueOrDefault(
                                      currentUserDocument?.pasajeroNombre,
                                      '')) {
                                await currentUserReference!
                                    .update(createJojuUsersRecordData(
                                  pasajeroLogoutTime: getCurrentTimestamp,
                                  isLoggedIntruefalse: false,
                                  pasajeroIsLoggedIn: false,
                                  pasajeroIsActive: false,
                                  isSessionExpiredPasajero: true,
                                ));
                              } else {
                                return;
                              }

                              GoRouter.of(context).prepareAuthEvent();
                              await authManager.signOut();
                              GoRouter.of(context).clearRedirectLocation();

                              context.goNamedAuth(
                                  WelcomeWidget.routeName, context.mounted);
                            },
                            child: Icon(
                              Icons.login_outlined,
                              color: Color(0xFFFE0408),
                              size: 50.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
