import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'role_check_page_model.dart';
export 'role_check_page_model.dart';

class RoleCheckPageWidget extends StatefulWidget {
  const RoleCheckPageWidget({super.key});

  static String routeName = 'RoleCheckPage';
  static String routePath = '/roleCheckPage';

  @override
  State<RoleCheckPageWidget> createState() => _RoleCheckPageWidgetState();
}

class _RoleCheckPageWidgetState extends State<RoleCheckPageWidget> {
  late RoleCheckPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RoleCheckPageModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (FFAppState().lastUserRole == 'Chofer' ? true : false) {
        context.pushNamed(ChoferMainLoginWidget.routeName);

        return;
      } else {
        context.pushNamed(PasajeroMainLoginWidget.routeName);

        return;
      }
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
    context.watch<FFAppState>();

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
                height: 900.0,
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
