import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';

import '/auth/base_auth_user_provider.dart';

import '/backend/push_notifications/push_notifications_handler.dart'
    show PushNotificationsHandler;
import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) => appStateNotifier.loggedIn
          ? RoleCheckPageWidget()
          : RoleCheckPageWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => appStateNotifier.loggedIn
              ? RoleCheckPageWidget()
              : RoleCheckPageWidget(),
        ),
        FFRoute(
          name: WelcomeWidget.routeName,
          path: WelcomeWidget.routePath,
          builder: (context, params) => WelcomeWidget(),
        ),
        FFRoute(
          name: PasajeroMainLoginWidget.routeName,
          path: PasajeroMainLoginWidget.routePath,
          builder: (context, params) => PasajeroMainLoginWidget(),
        ),
        FFRoute(
          name: ChoferMainLoginWidget.routeName,
          path: ChoferMainLoginWidget.routePath,
          builder: (context, params) => ChoferMainLoginWidget(),
        ),
        FFRoute(
          name: PasajeroCrearCuentaWidget.routeName,
          path: PasajeroCrearCuentaWidget.routePath,
          builder: (context, params) => PasajeroCrearCuentaWidget(),
        ),
        FFRoute(
          name: PasajeroOnboardingWidget.routeName,
          path: PasajeroOnboardingWidget.routePath,
          builder: (context, params) => PasajeroOnboardingWidget(),
        ),
        FFRoute(
          name: ChoferOnboardingWidget.routeName,
          path: ChoferOnboardingWidget.routePath,
          requireAuth: true,
          builder: (context, params) => ChoferOnboardingWidget(),
        ),
        FFRoute(
          name: PasajeroColectarNbreCedulaNaciWidget.routeName,
          path: PasajeroColectarNbreCedulaNaciWidget.routePath,
          builder: (context, params) => PasajeroColectarNbreCedulaNaciWidget(),
        ),
        FFRoute(
          name: PasajeroColectarNbreCedulaNaciVeriWidget.routeName,
          path: PasajeroColectarNbreCedulaNaciVeriWidget.routePath,
          builder: (context, params) =>
              PasajeroColectarNbreCedulaNaciVeriWidget(
            pasajeronombre: params.getParam(
              'pasajeronombre',
              ParamType.String,
            ),
            pasajeroCedulaNum: params.getParam(
              'pasajeroCedulaNum',
              ParamType.String,
            ),
            pasajorTelefono: params.getParam(
              'pasajorTelefono',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: ChoferColectarWidget.routeName,
          path: ChoferColectarWidget.routePath,
          builder: (context, params) => ChoferColectarWidget(),
        ),
        FFRoute(
          name: PasajeroHomeWidget.routeName,
          path: PasajeroHomeWidget.routePath,
          requireAuth: true,
          builder: (context, params) => PasajeroHomeWidget(),
        ),
        FFRoute(
          name: SoportepasajeroWidget.routeName,
          path: SoportepasajeroWidget.routePath,
          requireAuth: true,
          builder: (context, params) => SoportepasajeroWidget(),
        ),
        FFRoute(
          name: TerminosDeServicioWidget.routeName,
          path: TerminosDeServicioWidget.routePath,
          requireAuth: true,
          builder: (context, params) => TerminosDeServicioWidget(),
        ),
        FFRoute(
          name: ChoferubicacionWidget.routeName,
          path: ChoferubicacionWidget.routePath,
          requireAuth: true,
          builder: (context, params) => ChoferubicacionWidget(),
        ),
        FFRoute(
          name: PermisioDeUbicacionWidget.routeName,
          path: PermisioDeUbicacionWidget.routePath,
          requireAuth: true,
          builder: (context, params) => PermisioDeUbicacionWidget(),
        ),
        FFRoute(
          name: TipodeVehiculoPreferidoWidget.routeName,
          path: TipodeVehiculoPreferidoWidget.routePath,
          requireAuth: true,
          builder: (context, params) => TipodeVehiculoPreferidoWidget(),
        ),
        FFRoute(
          name: BorrarCuentaChoferWidget.routeName,
          path: BorrarCuentaChoferWidget.routePath,
          requireAuth: true,
          builder: (context, params) => BorrarCuentaChoferWidget(),
        ),
        FFRoute(
          name: ChoferHomeWidget.routeName,
          path: ChoferHomeWidget.routePath,
          requireAuth: true,
          builder: (context, params) => ChoferHomeWidget(),
        ),
        FFRoute(
          name: PasajeroCedulaFotoFrontBackWidget.routeName,
          path: PasajeroCedulaFotoFrontBackWidget.routePath,
          builder: (context, params) => PasajeroCedulaFotoFrontBackWidget(),
        ),
        FFRoute(
          name: PasajeroFotoPerfilWidget.routeName,
          path: PasajeroFotoPerfilWidget.routePath,
          builder: (context, params) => PasajeroFotoPerfilWidget(),
        ),
        FFRoute(
          name: ChoferLicenciaFrenteAlrevezWidget.routeName,
          path: ChoferLicenciaFrenteAlrevezWidget.routePath,
          builder: (context, params) => ChoferLicenciaFrenteAlrevezWidget(),
        ),
        FFRoute(
          name: ChoferRegistroFrenteAlrevezWidget.routeName,
          path: ChoferRegistroFrenteAlrevezWidget.routePath,
          builder: (context, params) => ChoferRegistroFrenteAlrevezWidget(),
        ),
        FFRoute(
          name: ChoferFotoPerfilWidget.routeName,
          path: ChoferFotoPerfilWidget.routePath,
          builder: (context, params) => ChoferFotoPerfilWidget(),
        ),
        FFRoute(
          name: PasajerocercaWidget.routeName,
          path: PasajerocercaWidget.routePath,
          requireAuth: true,
          builder: (context, params) => PasajerocercaWidget(),
        ),
        FFRoute(
          name: ChoferCercaWidget.routeName,
          path: ChoferCercaWidget.routePath,
          requireAuth: true,
          builder: (context, params) => ChoferCercaWidget(),
        ),
        FFRoute(
          name: PasajeroUbicacionWidget.routeName,
          path: PasajeroUbicacionWidget.routePath,
          requireAuth: true,
          builder: (context, params) => PasajeroUbicacionWidget(),
        ),
        FFRoute(
          name: BorrarCuentaPasajeroWidget.routeName,
          path: BorrarCuentaPasajeroWidget.routePath,
          requireAuth: true,
          builder: (context, params) => BorrarCuentaPasajeroWidget(),
        ),
        FFRoute(
          name: MensajeAlPasajeroWidget.routeName,
          path: MensajeAlPasajeroWidget.routePath,
          requireAuth: true,
          builder: (context, params) => MensajeAlPasajeroWidget(
            pasatelefono: params.getParam(
              'pasatelefono',
              ParamType.String,
            ),
            whatsappinitiated: params.getParam(
              'whatsappinitiated',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: ChoferesBlocqueadosWidget.routeName,
          path: ChoferesBlocqueadosWidget.routePath,
          builder: (context, params) => ChoferesBlocqueadosWidget(),
        ),
        FFRoute(
          name: PasajeroBlocqueadosWidget.routeName,
          path: PasajeroBlocqueadosWidget.routePath,
          builder: (context, params) => PasajeroBlocqueadosWidget(),
        ),
        FFRoute(
          name: PasajeroDestinationWidget.routeName,
          path: PasajeroDestinationWidget.routePath,
          builder: (context, params) => PasajeroDestinationWidget(),
        ),
        FFRoute(
          name: SoportechoferWidget.routeName,
          path: SoportechoferWidget.routePath,
          requireAuth: true,
          builder: (context, params) => SoportechoferWidget(),
        ),
        FFRoute(
          name: ChoferMembresiaWidget.routeName,
          path: ChoferMembresiaWidget.routePath,
          builder: (context, params) => ChoferMembresiaWidget(),
        ),
        FFRoute(
          name: JoJuPasajeroTutorialsWidget.routeName,
          path: JoJuPasajeroTutorialsWidget.routePath,
          builder: (context, params) => JoJuPasajeroTutorialsWidget(),
        ),
        FFRoute(
          name: ChoferCrearCuentaWidget.routeName,
          path: ChoferCrearCuentaWidget.routePath,
          builder: (context, params) => ChoferCrearCuentaWidget(),
        ),
        FFRoute(
          name: MensajeAlChoferWidget.routeName,
          path: MensajeAlChoferWidget.routePath,
          builder: (context, params) => MensajeAlChoferWidget(
            mensajeAlChofer: params.getParam(
              'mensajeAlChofer',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: JoJuChoferTutorialsWidget.routeName,
          path: JoJuChoferTutorialsWidget.routePath,
          builder: (context, params) => JoJuChoferTutorialsWidget(),
        ),
        FFRoute(
          name: MensajeAlSoporteWidget.routeName,
          path: MensajeAlSoporteWidget.routePath,
          builder: (context, params) => MensajeAlSoporteWidget(
            pasatelefono: params.getParam(
              'pasatelefono',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: JoJuSoporteWidget.routeName,
          path: JoJuSoporteWidget.routePath,
          builder: (context, params) => JoJuSoporteWidget(),
        ),
        FFRoute(
          name: RoleCheckPageWidget.routeName,
          path: RoleCheckPageWidget.routePath,
          builder: (context, params) => RoleCheckPageWidget(),
        ),
        FFRoute(
          name: SplashPageForPasajeroWidget.routeName,
          path: SplashPageForPasajeroWidget.routePath,
          builder: (context, params) => SplashPageForPasajeroWidget(),
        ),
        FFRoute(
          name: SplashPageForChoferWidget.routeName,
          path: SplashPageForChoferWidget.routePath,
          builder: (context, params) => SplashPageForChoferWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
      observers: [routeObserver],
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
    StructBuilder<T>? structBuilder,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
      structBuilder: structBuilder,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/roleCheckPage';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Container(
                  color: Colors.transparent,
                  child: Image.asset(
                    'assets/images/JNc7QBGnlBBZ_1242_2688.png',
                    fit: BoxFit.cover,
                  ),
                )
              : PushNotificationsHandler(child: page);

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
