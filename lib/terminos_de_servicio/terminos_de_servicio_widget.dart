import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'terminos_de_servicio_model.dart';
export 'terminos_de_servicio_model.dart';

class TerminosDeServicioWidget extends StatefulWidget {
  const TerminosDeServicioWidget({super.key});

  static String routeName = 'TerminosDeServicio';
  static String routePath = '/terminosDeServicio';

  @override
  State<TerminosDeServicioWidget> createState() =>
      _TerminosDeServicioWidgetState();
}

class _TerminosDeServicioWidgetState extends State<TerminosDeServicioWidget> {
  late TerminosDeServicioModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TerminosDeServicioModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          automaticallyImplyLeading: false,
          title: Align(
            alignment: AlignmentDirectional(0.0, -1.0),
            child: Text(
              'Terminos De Servicio',
              textAlign: TextAlign.center,
              style: FlutterFlowTheme.of(context).headlineMedium.override(
                    font: GoogleFonts.interTight(
                      fontWeight: FlutterFlowTheme.of(context)
                          .headlineMedium
                          .fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                    ),
                    color: Colors.white,
                    fontSize: 22.0,
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                  ),
            ),
          ),
          actions: [],
          centerTitle: false,
          elevation: 2.0,
        ),
        body: Stack(
          children: [
            Stack(
              children: [
                Stack(
                  children: [
                    SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          RichText(
                            textScaler: MediaQuery.of(context).textScaler,
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text:
                                      '\n\n\n• Derechos y responsabilidades del usuario:\nJoJu falicita la conexcion entre chofer y pasajero.  Es la responsibilidad de cada miembre de JoJu de comportarse en una manera respeutosa.   \n\n\n• Uso de Pin\nEl uso de Pin es obligatorio. El usario  debe presentar un pin y el chofer lo tiene que pedir. Esto es para la seguridad de ambos\n\n\n• Actividades prohibidas:\nJoJu no permite el abuso de ninguna persona en ningun momento. Si hay una queja contra su persona y encontramos probabilidad que usted es culpabla sera eliminado de JoJu por un termino no menos de 1 año. Usamos su cedula para verificar si usted ha sido eliminado.\n\n•\tPolitica de Privacidad:\nSu informacion es guardada y asegurada.  Ingresar a JoJu indica que usted nos da permiso de mostrar su ubicacion a choferes dentro de 3 kilometros de su ubicacion.\n\n•\tPago:\nPor ahora JoJu no maneja servicio de pago con tarjeta.  Porque tarjetas de credito cobran por su uso y es nuestra mission de que el pasaje sea mas economico para el pasajero y que rinda mas ganancias al chofer JoJu solo usa la forma de pago en efectivo. En el futuro si es algo que nuestros miembros desean lo adaptamos. Si desea ese servicio escriba a salgonzalez09@gmail.com.\n\n•\tGestion de Cuentas:\nSu informacion se mantiene Segura por una empreza afuera de JoJu que es experta en mantener informacion personal segura.\n\n•\tResolucion de disputas:\nSe recomienda que antes de aceptar la transportacion usted este de acuerdo con el precio. Si algo pasa que hace que el precio suba por favor hable con el chofer.\n\n•\tLimitacion de Responsabilidad:\nJoJu solo falicita la comunicacion entre el chofer y pasajero. No temenos ninguna otra responsabilidad.  JoJu hace todo lo possible de verificar la informacion entregada pero se recomienda que ambos revisen los documentos como licencia y cedula.  \n\n•\tModificacion delos Terminos:\nNosotros reservamos el derecho de modificar los terminos de uso sin tener que avisar.  \n\n•\tDerechos de autor y propiedad intelectual\nJoJu es un app. Toda la informacion de Joju es de JoJu y nadie tiene permiso de usar ninguna informacion sin el permiso que tiene que ser escrito.\n\n•\tProteccion Juridica:\nJoJu no tiene ninguna responsabilidad afuera de hacer la conexion entre pasajero y chofer. \n\n•\tClaridad y expectativas:\nEs la expectativa de cada miembre de JoJu de comportarse con respeto a todos en todo momentos.\n\n•\tResonsabilidad del Usario:\nSi JoJu encuentra que usted es culpabla de no ser respetuoso JoJu reserva el derecho de elminar su cuenta inmediatamente.\n\n•\tProteccion de la propiedad intelectual:\nNadie tiene derecho de usar ninguna marca, codico de JoJu sin permiso. Permiso se puede pedir a salgonzalez09@gmail.com\n',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                                TextSpan(
                                  text: 'bold',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                                TextSpan(
                                  text: ', ',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                                TextSpan(
                                  text: 'italics',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle: FontStyle.italic,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FontStyle.italic,
                                      ),
                                ),
                                TextSpan(
                                  text: ', and ',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                                TextSpan(
                                  text: 'underline',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                        decoration: TextDecoration.underline,
                                      ),
                                ),
                                TextSpan(
                                  text: ', unlike plain text.',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                )
                              ],
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Align(
              alignment: AlignmentDirectional(-1.0, -1.0),
              child: FlutterFlowIconButton(
                borderRadius: 8.0,
                buttonSize: 40.0,
                fillColor: Color(0xFFF2F2F6),
                icon: Icon(
                  Icons.turn_left,
                  color: Color(0xFF0B0B0B),
                  size: 28.0,
                ),
                onPressed: () async {
                  if (valueOrDefault(currentUserDocument?.choferNombre, '') !=
                          '') {
                    context.pushNamed(ChoferHomeWidget.routeName);

                    return;
                  } else {
                    context.pushNamed(PasajeroHomeWidget.routeName);

                    return;
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
