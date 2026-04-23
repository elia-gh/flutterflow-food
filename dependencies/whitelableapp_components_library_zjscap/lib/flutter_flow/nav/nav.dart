import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';

import '/main.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:ff_commons/flutter_flow/lat_lng.dart';
import 'package:ff_commons/flutter_flow/place.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'serialization_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey =
    '__transition_info__whitelableapp_components_library_zjscap';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  bool showSplashImage = true;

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
      errorBuilder: (context, state) => HomePageWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => HomePageWidget(),
        ),
        FFRoute(
          name: HomePageWidget.routeName,
          path: HomePageWidget.routePath,
          builder: (context, params) => HomePageWidget(),
        ),
        FFRoute(
          name: CardsTestPageWidget.routeName,
          path: CardsTestPageWidget.routePath,
          builder: (context, params) => CardsTestPageWidget(),
        ),
        FFRoute(
          name: PickerTestPageWidget.routeName,
          path: PickerTestPageWidget.routePath,
          builder: (context, params) => PickerTestPageWidget(),
        ),
        FFRoute(
          name: TabTestWidget.routeName,
          path: TabTestWidget.routePath,
          builder: (context, params) => TabTestWidget(),
        ),
        FFRoute(
          name: ButtonTestPageWidget.routeName,
          path: ButtonTestPageWidget.routePath,
          builder: (context, params) => ButtonTestPageWidget(),
        ),
        FFRoute(
          name: GraphTestPageWidget.routeName,
          path: GraphTestPageWidget.routePath,
          builder: (context, params) => GraphTestPageWidget(),
        ),
        FFRoute(
          name: InputBaseTestPageWidget.routeName,
          path: InputBaseTestPageWidget.routePath,
          builder: (context, params) => InputBaseTestPageWidget(),
        ),
        FFRoute(
          name: HeaderTestPageWidget.routeName,
          path: HeaderTestPageWidget.routePath,
          builder: (context, params) => HeaderTestPageWidget(),
        ),
        FFRoute(
          name: InputFieldsTestPageWidget.routeName,
          path: InputFieldsTestPageWidget.routePath,
          builder: (context, params) => InputFieldsTestPageWidget(),
        ),
        FFRoute(
          name: CardsSwipeActionTestPageWidget.routeName,
          path: CardsSwipeActionTestPageWidget.routePath,
          builder: (context, params) => CardsSwipeActionTestPageWidget(),
        ),
        FFRoute(
          name: ListItemTestWidget.routeName,
          path: ListItemTestWidget.routePath,
          builder: (context, params) => ListItemTestWidget(),
        ),
        FFRoute(
          name: ProgressBarTestPageWidget.routeName,
          path: ProgressBarTestPageWidget.routePath,
          builder: (context, params) => ProgressBarTestPageWidget(),
        ),
        FFRoute(
          name: SubcardPageWidget.routeName,
          path: SubcardPageWidget.routePath,
          builder: (context, params) => SubcardPageWidget(),
        ),
        FFRoute(
          name: SubcardtestPage2Widget.routeName,
          path: SubcardtestPage2Widget.routePath,
          builder: (context, params) => SubcardtestPage2Widget(),
        ),
        FFRoute(
          name: ButtonIndicatorTestPageWidget.routeName,
          path: ButtonIndicatorTestPageWidget.routePath,
          builder: (context, params) => ButtonIndicatorTestPageWidget(),
        ),
        FFRoute(
          name: TesttitleWidget.routeName,
          path: TesttitleWidget.routePath,
          builder: (context, params) => TesttitleWidget(),
        ),
        FFRoute(
          name: PopUpTestPageWidget.routeName,
          path: PopUpTestPageWidget.routePath,
          builder: (context, params) => PopUpTestPageWidget(),
        ),
        FFRoute(
          name: FilterTestPageWidget.routeName,
          path: FilterTestPageWidget.routePath,
          builder: (context, params) => FilterTestPageWidget(),
        ),
        FFRoute(
          name: ImageAndVideoTestWidget.routeName,
          path: ImageAndVideoTestWidget.routePath,
          builder: (context, params) => ImageAndVideoTestWidget(),
        ),
        FFRoute(
          name: QuestionsAndResponseTestPageWidget.routeName,
          path: QuestionsAndResponseTestPageWidget.routePath,
          builder: (context, params) => QuestionsAndResponseTestPageWidget(),
        ),
        FFRoute(
          name: SlidersTestPageWidget.routeName,
          path: SlidersTestPageWidget.routePath,
          builder: (context, params) => SlidersTestPageWidget(),
        ),
        FFRoute(
          name: DarkModeBGWidget.routeName,
          path: DarkModeBGWidget.routePath,
          builder: (context, params) => DarkModeBGWidget(),
        ),
        FFRoute(
          name: ThemesTestWidget.routeName,
          path: ThemesTestWidget.routePath,
          builder: (context, params) => ThemesTestWidget(),
        ),
        FFRoute(
          name: AIBubblesWidget.routeName,
          path: AIBubblesWidget.routePath,
          builder: (context, params) => AIBubblesWidget(),
        ),
        FFRoute(
          name: TestResultWebViewWidget.routeName,
          path: TestResultWebViewWidget.routePath,
          builder: (context, params) => TestResultWebViewWidget(
            headerDescription: params.getParam(
              'headerDescription',
              ParamType.String,
            ),
            headerTitle: params.getParam(
              'headerTitle',
              ParamType.String,
            ),
            webviewURL: params.getParam(
              'webviewURL',
              ParamType.String,
            ),
            isAIBubbleWomen: params.getParam(
              'isAIBubbleWomen',
              ParamType.bool,
            ),
          ),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
      observers: [routeObserver],
    );

void initializeRoutes({
  String? homePageWidgetName,
  String? homePageWidgetPath,
  String? cardsTestPageWidgetName,
  String? cardsTestPageWidgetPath,
  String? pickerTestPageWidgetName,
  String? pickerTestPageWidgetPath,
  String? tabTestWidgetName,
  String? tabTestWidgetPath,
  String? buttonTestPageWidgetName,
  String? buttonTestPageWidgetPath,
  String? graphTestPageWidgetName,
  String? graphTestPageWidgetPath,
  String? inputBaseTestPageWidgetName,
  String? inputBaseTestPageWidgetPath,
  String? headerTestPageWidgetName,
  String? headerTestPageWidgetPath,
  String? inputFieldsTestPageWidgetName,
  String? inputFieldsTestPageWidgetPath,
  String? cardsSwipeActionTestPageWidgetName,
  String? cardsSwipeActionTestPageWidgetPath,
  String? listItemTestWidgetName,
  String? listItemTestWidgetPath,
  String? progressBarTestPageWidgetName,
  String? progressBarTestPageWidgetPath,
  String? subcardPageWidgetName,
  String? subcardPageWidgetPath,
  String? subcardtestPage2WidgetName,
  String? subcardtestPage2WidgetPath,
  String? buttonIndicatorTestPageWidgetName,
  String? buttonIndicatorTestPageWidgetPath,
  String? testtitleWidgetName,
  String? testtitleWidgetPath,
  String? popUpTestPageWidgetName,
  String? popUpTestPageWidgetPath,
  String? filterTestPageWidgetName,
  String? filterTestPageWidgetPath,
  String? imageAndVideoTestWidgetName,
  String? imageAndVideoTestWidgetPath,
  String? questionsAndResponseTestPageWidgetName,
  String? questionsAndResponseTestPageWidgetPath,
  String? slidersTestPageWidgetName,
  String? slidersTestPageWidgetPath,
  String? darkModeBGWidgetName,
  String? darkModeBGWidgetPath,
  String? themesTestWidgetName,
  String? themesTestWidgetPath,
  String? aIBubblesWidgetName,
  String? aIBubblesWidgetPath,
  String? testResultWebViewWidgetName,
  String? testResultWebViewWidgetPath,
}) {
  HomePageWidget.maybeSetRouteName(homePageWidgetName);
  HomePageWidget.maybeSetRoutePath(homePageWidgetPath);
  CardsTestPageWidget.maybeSetRouteName(cardsTestPageWidgetName);
  CardsTestPageWidget.maybeSetRoutePath(cardsTestPageWidgetPath);
  PickerTestPageWidget.maybeSetRouteName(pickerTestPageWidgetName);
  PickerTestPageWidget.maybeSetRoutePath(pickerTestPageWidgetPath);
  TabTestWidget.maybeSetRouteName(tabTestWidgetName);
  TabTestWidget.maybeSetRoutePath(tabTestWidgetPath);
  ButtonTestPageWidget.maybeSetRouteName(buttonTestPageWidgetName);
  ButtonTestPageWidget.maybeSetRoutePath(buttonTestPageWidgetPath);
  GraphTestPageWidget.maybeSetRouteName(graphTestPageWidgetName);
  GraphTestPageWidget.maybeSetRoutePath(graphTestPageWidgetPath);
  InputBaseTestPageWidget.maybeSetRouteName(inputBaseTestPageWidgetName);
  InputBaseTestPageWidget.maybeSetRoutePath(inputBaseTestPageWidgetPath);
  HeaderTestPageWidget.maybeSetRouteName(headerTestPageWidgetName);
  HeaderTestPageWidget.maybeSetRoutePath(headerTestPageWidgetPath);
  InputFieldsTestPageWidget.maybeSetRouteName(inputFieldsTestPageWidgetName);
  InputFieldsTestPageWidget.maybeSetRoutePath(inputFieldsTestPageWidgetPath);
  CardsSwipeActionTestPageWidget.maybeSetRouteName(
      cardsSwipeActionTestPageWidgetName);
  CardsSwipeActionTestPageWidget.maybeSetRoutePath(
      cardsSwipeActionTestPageWidgetPath);
  ListItemTestWidget.maybeSetRouteName(listItemTestWidgetName);
  ListItemTestWidget.maybeSetRoutePath(listItemTestWidgetPath);
  ProgressBarTestPageWidget.maybeSetRouteName(progressBarTestPageWidgetName);
  ProgressBarTestPageWidget.maybeSetRoutePath(progressBarTestPageWidgetPath);
  SubcardPageWidget.maybeSetRouteName(subcardPageWidgetName);
  SubcardPageWidget.maybeSetRoutePath(subcardPageWidgetPath);
  SubcardtestPage2Widget.maybeSetRouteName(subcardtestPage2WidgetName);
  SubcardtestPage2Widget.maybeSetRoutePath(subcardtestPage2WidgetPath);
  ButtonIndicatorTestPageWidget.maybeSetRouteName(
      buttonIndicatorTestPageWidgetName);
  ButtonIndicatorTestPageWidget.maybeSetRoutePath(
      buttonIndicatorTestPageWidgetPath);
  TesttitleWidget.maybeSetRouteName(testtitleWidgetName);
  TesttitleWidget.maybeSetRoutePath(testtitleWidgetPath);
  PopUpTestPageWidget.maybeSetRouteName(popUpTestPageWidgetName);
  PopUpTestPageWidget.maybeSetRoutePath(popUpTestPageWidgetPath);
  FilterTestPageWidget.maybeSetRouteName(filterTestPageWidgetName);
  FilterTestPageWidget.maybeSetRoutePath(filterTestPageWidgetPath);
  ImageAndVideoTestWidget.maybeSetRouteName(imageAndVideoTestWidgetName);
  ImageAndVideoTestWidget.maybeSetRoutePath(imageAndVideoTestWidgetPath);
  QuestionsAndResponseTestPageWidget.maybeSetRouteName(
      questionsAndResponseTestPageWidgetName);
  QuestionsAndResponseTestPageWidget.maybeSetRoutePath(
      questionsAndResponseTestPageWidgetPath);
  SlidersTestPageWidget.maybeSetRouteName(slidersTestPageWidgetName);
  SlidersTestPageWidget.maybeSetRoutePath(slidersTestPageWidgetPath);
  DarkModeBGWidget.maybeSetRouteName(darkModeBGWidgetName);
  DarkModeBGWidget.maybeSetRoutePath(darkModeBGWidgetPath);
  ThemesTestWidget.maybeSetRouteName(themesTestWidgetName);
  ThemesTestWidget.maybeSetRoutePath(themesTestWidgetPath);
  AIBubblesWidget.maybeSetRouteName(aIBubblesWidgetName);
  AIBubblesWidget.maybeSetRoutePath(aIBubblesWidgetPath);
  TestResultWebViewWidget.maybeSetRouteName(testResultWebViewWidgetName);
  TestResultWebViewWidget.maybeSetRoutePath(testResultWebViewWidgetPath);
}

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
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
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  name: state.name,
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
              : MaterialPage(
                  key: state.pageKey, name: state.name, child: child);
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

  static TransitionInfo appDefault() => TransitionInfo(
        hasTransition: true,
        transitionType: PageTransitionType.fade,
        duration: Duration(milliseconds: 0),
      );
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
