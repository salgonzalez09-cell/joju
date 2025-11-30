import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'splash_page_for_chofer_model.dart';
export 'splash_page_for_chofer_model.dart';

class SplashPageForChoferWidget extends StatefulWidget {
  const SplashPageForChoferWidget({super.key});

  static String routeName = 'SplashPageForChofer';
  static String routePath = '/splashPageForChofer';

  @override
  State<SplashPageForChoferWidget> createState() =>
      _SplashPageForChoferWidgetState();
}

class _SplashPageForChoferWidgetState extends State<SplashPageForChoferWidget> {
  late SplashPageForChoferModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SplashPageForChoferModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(
        Duration(
          milliseconds: 750,
        ),
      );

      context.pushNamed(ChoferHomeWidget.routeName);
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
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.asset(
                'assets/images/JNc7QBGnlBBZ_1242_2688.png',
                width: 400.0,
                height: 852.0,
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
