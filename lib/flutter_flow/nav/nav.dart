import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '/backend/schema/structs/index.dart';

import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';
import 'package:whitelableapp_components_library_zjscap/index.dart'
    as $whitelableapp_components_library_zjscap;

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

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

GoRouter createRouter(AppStateNotifier appStateNotifier) {
  $whitelableapp_components_library_zjscap.initializeRoutes(
    homePageWidgetName: 'whitelableapp_components_library_zjscap.HomePage',
    homePageWidgetPath: '/homePage',
    cardsTestPageWidgetName:
        'whitelableapp_components_library_zjscap.CardsTestPage',
    cardsTestPageWidgetPath: '/cardsTestPage',
    pickerTestPageWidgetName:
        'whitelableapp_components_library_zjscap.PickerTestPage',
    pickerTestPageWidgetPath: '/pickerTestPage',
    tabTestWidgetName: 'whitelableapp_components_library_zjscap.TabTest',
    tabTestWidgetPath: '/tabTest',
    buttonTestPageWidgetName:
        'whitelableapp_components_library_zjscap.ButtonTestPage',
    buttonTestPageWidgetPath: '/buttonTestPage',
    graphTestPageWidgetName:
        'whitelableapp_components_library_zjscap.GraphTestPage',
    graphTestPageWidgetPath: '/graphTestPage',
    inputBaseTestPageWidgetName:
        'whitelableapp_components_library_zjscap.InputBaseTestPage',
    inputBaseTestPageWidgetPath: '/inputBaseTestPage',
    headerTestPageWidgetName:
        'whitelableapp_components_library_zjscap.HeaderTestPage',
    headerTestPageWidgetPath: '/headerTestPage',
    inputFieldsTestPageWidgetName:
        'whitelableapp_components_library_zjscap.InputFieldsTestPage',
    inputFieldsTestPageWidgetPath: '/inputFieldsTestPage',
    cardsSwipeActionTestPageWidgetName:
        'whitelableapp_components_library_zjscap.CardsSwipeActionTestPage',
    cardsSwipeActionTestPageWidgetPath: '/cardsSwipeActionTestPage',
    listItemTestWidgetName:
        'whitelableapp_components_library_zjscap.ListItemTest',
    listItemTestWidgetPath: '/listItemTest',
    progressBarTestPageWidgetName:
        'whitelableapp_components_library_zjscap.ProgressBarTestPage',
    progressBarTestPageWidgetPath: '/progressBarTestPage',
    subcardPageWidgetName:
        'whitelableapp_components_library_zjscap.SubcardPage',
    subcardPageWidgetPath: '/subcardPage',
    subcardtestPage2WidgetName:
        'whitelableapp_components_library_zjscap.SubcardtestPage2',
    subcardtestPage2WidgetPath: '/subcardtestPage2',
    buttonIndicatorTestPageWidgetName:
        'whitelableapp_components_library_zjscap.ButtonIndicatorTestPage',
    buttonIndicatorTestPageWidgetPath: '/buttonIndicatorTestPage',
    testtitleWidgetName: 'whitelableapp_components_library_zjscap.testtitle',
    testtitleWidgetPath: '/testtitle',
    popUpTestPageWidgetName:
        'whitelableapp_components_library_zjscap.PopUpTestPage',
    popUpTestPageWidgetPath: '/popUpTestPage',
    filterTestPageWidgetName:
        'whitelableapp_components_library_zjscap.FilterTestPage',
    filterTestPageWidgetPath: '/filterTestPage',
    imageAndVideoTestWidgetName:
        'whitelableapp_components_library_zjscap.ImageAndVideoTest',
    imageAndVideoTestWidgetPath: '/imageAndVideoTest',
    questionsAndResponseTestPageWidgetName:
        'whitelableapp_components_library_zjscap.QuestionsAndResponseTestPage',
    questionsAndResponseTestPageWidgetPath: '/questionsAndResponseTestPage',
    slidersTestPageWidgetName:
        'whitelableapp_components_library_zjscap.SlidersTestPage',
    slidersTestPageWidgetPath: '/slidersTestPage',
    darkModeBGWidgetName: 'whitelableapp_components_library_zjscap.DarkModeBG',
    darkModeBGWidgetPath: '/darkModeBG',
    themesTestWidgetName: 'whitelableapp_components_library_zjscap.ThemesTest',
    themesTestWidgetPath: '/themesTest',
    aIBubblesWidgetName: 'whitelableapp_components_library_zjscap.AI_bubbles',
    aIBubblesWidgetPath: '/aIBubbles',
    testResultWebViewWidgetName:
        'whitelableapp_components_library_zjscap.TestResultWebView',
  );

  return GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    refreshListenable: appStateNotifier,
    navigatorKey: appNavigatorKey,
    errorBuilder: (context, state) => NavigationPageWidget(),
    routes: [
      FFRoute(
        name: '_initialize',
        path: '/',
        builder: (context, _) => NavigationPageWidget(),
      ),
      FFRoute(
        name: NavigationPageWidget.routeName,
        path: NavigationPageWidget.routePath,
        builder: (context, params) => NavigationPageWidget(),
      ),
      FFRoute(
        name: FoodChronoWidget.routeName,
        path: FoodChronoWidget.routePath,
        builder: (context, params) => FoodChronoWidget(),
      ),
      FFRoute(
        name: FoodListWidget.routeName,
        path: FoodListWidget.routePath,
        builder: (context, params) => FoodListWidget(),
      ),
      FFRoute(
        name: FoodPreparationWidget.routeName,
        path: FoodPreparationWidget.routePath,
        builder: (context, params) => FoodPreparationWidget(),
      ),
      FFRoute(
        name: FoodRecipesListWidget.routeName,
        path: FoodRecipesListWidget.routePath,
        builder: (context, params) => FoodRecipesListWidget(),
      ),
      FFRoute(
        name: FoodSingleItemDetailWidget.routeName,
        path: FoodSingleItemDetailWidget.routePath,
        builder: (context, params) => FoodSingleItemDetailWidget(
          foodId: params.getParam(
            'foodId',
            ParamType.int,
          ),
          calories: params.getParam(
            'calories',
            ParamType.String,
          ),
          carbsContent: params.getParam(
            'carbsContent',
            ParamType.JSON,
          ),
          fatContent: params.getParam(
            'fatContent',
            ParamType.JSON,
          ),
          proteinContent: params.getParam(
            'proteinContent',
            ParamType.JSON,
          ),
          vitaminsContent: params.getParam(
            'vitaminsContent',
            ParamType.JSON,
          ),
          mineralContent: params.getParam(
            'mineralContent',
            ParamType.JSON,
          ),
          isFavorite: params.getParam(
            'isFavorite',
            ParamType.bool,
          ),
        ),
      ),
      FFRoute(
        name: FoodRecipeSingleItemDetailWidget.routeName,
        path: FoodRecipeSingleItemDetailWidget.routePath,
        builder: (context, params) => FoodRecipeSingleItemDetailWidget(
          recipeId: params.getParam(
            'recipeId',
            ParamType.int,
          ),
        ),
      ),
      FFRoute(
        name: FoodPreparationSingleItemDetailWidget.routeName,
        path: FoodPreparationSingleItemDetailWidget.routePath,
        builder: (context, params) => FoodPreparationSingleItemDetailWidget(
          prepData: params.getParam(
            'prepData',
            ParamType.JSON,
          ),
        ),
      ),
      FFRoute(
        name: FoodGuideListWidget.routeName,
        path: FoodGuideListWidget.routePath,
        builder: (context, params) => FoodGuideListWidget(),
      ),
      FFRoute(
        name: FoodGuideSingleItemDetailsWidget.routeName,
        path: FoodGuideSingleItemDetailsWidget.routePath,
        builder: (context, params) => FoodGuideSingleItemDetailsWidget(
          image: params.getParam(
            'image',
            ParamType.String,
          ),
          title: params.getParam(
            'title',
            ParamType.String,
          ),
          description: params.getParam(
            'description',
            ParamType.String,
          ),
          tips: params.getParam<String>(
            'tips',
            ParamType.String,
            isList: true,
          ),
        ),
      ),
      FFRoute(
        name: FoodRecipeSearchListWidget.routeName,
        path: FoodRecipeSearchListWidget.routePath,
        builder: (context, params) => FoodRecipeSearchListWidget(
          query: params.getParam(
            'query',
            ParamType.String,
          ),
          headerLabel: params.getParam(
            'headerLabel',
            ParamType.String,
          ),
        ),
      ),
      FFRoute(
        name: FoodDiaryWidget.routeName,
        path: FoodDiaryWidget.routePath,
        builder: (context, params) => FoodDiaryWidget(),
      ),
      FFRoute(
        name: FoodMetricsWidget.routeName,
        path: FoodMetricsWidget.routePath,
        builder: (context, params) => FoodMetricsWidget(),
      ),
      FFRoute(
        name: FoodDiarySelectFoodWidget.routeName,
        path: FoodDiarySelectFoodWidget.routePath,
        builder: (context, params) => FoodDiarySelectFoodWidget(),
      ),
      FFRoute(
        name: FoodDiarySelectFoodDetailScreenWidget.routeName,
        path: FoodDiarySelectFoodDetailScreenWidget.routePath,
        builder: (context, params) => FoodDiarySelectFoodDetailScreenWidget(
          foodId: params.getParam(
            'foodId',
            ParamType.int,
          ),
          calories: params.getParam(
            'calories',
            ParamType.String,
          ),
          carbsContent: params.getParam(
            'carbsContent',
            ParamType.JSON,
          ),
          fatContent: params.getParam(
            'fatContent',
            ParamType.JSON,
          ),
          proteinContent: params.getParam(
            'proteinContent',
            ParamType.JSON,
          ),
          vitaminsContent: params.getParam(
            'vitaminsContent',
            ParamType.JSON,
          ),
          mineralContent: params.getParam(
            'mineralContent',
            ParamType.JSON,
          ),
          image: params.getParam(
            'image',
            ParamType.String,
          ),
          foodTitle: params.getParam(
            'foodTitle',
            ParamType.String,
          ),
        ),
      ),
      FFRoute(
        name: FoodDiaryAddRecipeWidget.routeName,
        path: FoodDiaryAddRecipeWidget.routePath,
        builder: (context, params) => FoodDiaryAddRecipeWidget(
          foodId: params.getParam(
            'foodId',
            ParamType.int,
          ),
          calories: params.getParam(
            'calories',
            ParamType.String,
          ),
          image: params.getParam(
            'image',
            ParamType.String,
          ),
          foodTitle: params.getParam(
            'foodTitle',
            ParamType.String,
          ),
          ingredients: params.getParam(
            'ingredients',
            ParamType.String,
          ),
          minutes: params.getParam(
            'minutes',
            ParamType.String,
          ),
          servings: params.getParam(
            'servings',
            ParamType.String,
          ),
        ),
      ),
      FFRoute(
        name: FoodDiarySaveAsAMealWidget.routeName,
        path: FoodDiarySaveAsAMealWidget.routePath,
        builder: (context, params) => FoodDiarySaveAsAMealWidget(
          foodId: params.getParam(
            'foodId',
            ParamType.int,
          ),
          calories: params.getParam(
            'calories',
            ParamType.String,
          ),
          image: params.getParam(
            'image',
            ParamType.String,
          ),
          foodTitle: params.getParam(
            'foodTitle',
            ParamType.String,
          ),
          ingredients: params.getParam(
            'ingredients',
            ParamType.String,
          ),
          minutes: params.getParam(
            'minutes',
            ParamType.String,
          ),
          servings: params.getParam(
            'servings',
            ParamType.String,
          ),
          isPhotoUploaded: params.getParam(
            'isPhotoUploaded',
            ParamType.bool,
          ),
        ),
      ),
      FFRoute(
        name: FoodDashWhiteLabelWidget.routeName,
        path: FoodDashWhiteLabelWidget.routePath,
        builder: (context, params) => FoodDashWhiteLabelWidget(),
      ),
      FFRoute(
        name: FoodShoppingBasketWidget.routeName,
        path: FoodShoppingBasketWidget.routePath,
        builder: (context, params) => FoodShoppingBasketWidget(),
      ),
      FFRoute(
        name: $whitelableapp_components_library_zjscap.HomePageWidget.routeName,
        path: $whitelableapp_components_library_zjscap.HomePageWidget.routePath,
        builder: (context, params) =>
            $whitelableapp_components_library_zjscap.HomePageWidget(),
      ),
      FFRoute(
        name: $whitelableapp_components_library_zjscap
            .CardsTestPageWidget.routeName,
        path: $whitelableapp_components_library_zjscap
            .CardsTestPageWidget.routePath,
        builder: (context, params) =>
            $whitelableapp_components_library_zjscap.CardsTestPageWidget(),
      ),
      FFRoute(
        name: $whitelableapp_components_library_zjscap
            .PickerTestPageWidget.routeName,
        path: $whitelableapp_components_library_zjscap
            .PickerTestPageWidget.routePath,
        builder: (context, params) =>
            $whitelableapp_components_library_zjscap.PickerTestPageWidget(),
      ),
      FFRoute(
        name: $whitelableapp_components_library_zjscap.TabTestWidget.routeName,
        path: $whitelableapp_components_library_zjscap.TabTestWidget.routePath,
        builder: (context, params) =>
            $whitelableapp_components_library_zjscap.TabTestWidget(),
      ),
      FFRoute(
        name: $whitelableapp_components_library_zjscap
            .ButtonTestPageWidget.routeName,
        path: $whitelableapp_components_library_zjscap
            .ButtonTestPageWidget.routePath,
        builder: (context, params) =>
            $whitelableapp_components_library_zjscap.ButtonTestPageWidget(),
      ),
      FFRoute(
        name: $whitelableapp_components_library_zjscap
            .GraphTestPageWidget.routeName,
        path: $whitelableapp_components_library_zjscap
            .GraphTestPageWidget.routePath,
        builder: (context, params) =>
            $whitelableapp_components_library_zjscap.GraphTestPageWidget(),
      ),
      FFRoute(
        name: $whitelableapp_components_library_zjscap
            .InputBaseTestPageWidget.routeName,
        path: $whitelableapp_components_library_zjscap
            .InputBaseTestPageWidget.routePath,
        builder: (context, params) =>
            $whitelableapp_components_library_zjscap.InputBaseTestPageWidget(),
      ),
      FFRoute(
        name: $whitelableapp_components_library_zjscap
            .HeaderTestPageWidget.routeName,
        path: $whitelableapp_components_library_zjscap
            .HeaderTestPageWidget.routePath,
        builder: (context, params) =>
            $whitelableapp_components_library_zjscap.HeaderTestPageWidget(),
      ),
      FFRoute(
        name: $whitelableapp_components_library_zjscap
            .InputFieldsTestPageWidget.routeName,
        path: $whitelableapp_components_library_zjscap
            .InputFieldsTestPageWidget.routePath,
        builder: (context, params) => $whitelableapp_components_library_zjscap
            .InputFieldsTestPageWidget(),
      ),
      FFRoute(
        name: $whitelableapp_components_library_zjscap
            .CardsSwipeActionTestPageWidget.routeName,
        path: $whitelableapp_components_library_zjscap
            .CardsSwipeActionTestPageWidget.routePath,
        builder: (context, params) => $whitelableapp_components_library_zjscap
            .CardsSwipeActionTestPageWidget(),
      ),
      FFRoute(
        name: $whitelableapp_components_library_zjscap
            .ListItemTestWidget.routeName,
        path: $whitelableapp_components_library_zjscap
            .ListItemTestWidget.routePath,
        builder: (context, params) =>
            $whitelableapp_components_library_zjscap.ListItemTestWidget(),
      ),
      FFRoute(
        name: $whitelableapp_components_library_zjscap
            .ProgressBarTestPageWidget.routeName,
        path: $whitelableapp_components_library_zjscap
            .ProgressBarTestPageWidget.routePath,
        builder: (context, params) => $whitelableapp_components_library_zjscap
            .ProgressBarTestPageWidget(),
      ),
      FFRoute(
        name: $whitelableapp_components_library_zjscap
            .SubcardPageWidget.routeName,
        path: $whitelableapp_components_library_zjscap
            .SubcardPageWidget.routePath,
        builder: (context, params) =>
            $whitelableapp_components_library_zjscap.SubcardPageWidget(),
      ),
      FFRoute(
        name: $whitelableapp_components_library_zjscap
            .SubcardtestPage2Widget.routeName,
        path: $whitelableapp_components_library_zjscap
            .SubcardtestPage2Widget.routePath,
        builder: (context, params) =>
            $whitelableapp_components_library_zjscap.SubcardtestPage2Widget(),
      ),
      FFRoute(
        name: $whitelableapp_components_library_zjscap
            .ButtonIndicatorTestPageWidget.routeName,
        path: $whitelableapp_components_library_zjscap
            .ButtonIndicatorTestPageWidget.routePath,
        builder: (context, params) => $whitelableapp_components_library_zjscap
            .ButtonIndicatorTestPageWidget(),
      ),
      FFRoute(
        name:
            $whitelableapp_components_library_zjscap.TesttitleWidget.routeName,
        path:
            $whitelableapp_components_library_zjscap.TesttitleWidget.routePath,
        builder: (context, params) =>
            $whitelableapp_components_library_zjscap.TesttitleWidget(),
      ),
      FFRoute(
        name: $whitelableapp_components_library_zjscap
            .PopUpTestPageWidget.routeName,
        path: $whitelableapp_components_library_zjscap
            .PopUpTestPageWidget.routePath,
        builder: (context, params) =>
            $whitelableapp_components_library_zjscap.PopUpTestPageWidget(),
      ),
      FFRoute(
        name: $whitelableapp_components_library_zjscap
            .FilterTestPageWidget.routeName,
        path: $whitelableapp_components_library_zjscap
            .FilterTestPageWidget.routePath,
        builder: (context, params) =>
            $whitelableapp_components_library_zjscap.FilterTestPageWidget(),
      ),
      FFRoute(
        name: $whitelableapp_components_library_zjscap
            .ImageAndVideoTestWidget.routeName,
        path: $whitelableapp_components_library_zjscap
            .ImageAndVideoTestWidget.routePath,
        builder: (context, params) =>
            $whitelableapp_components_library_zjscap.ImageAndVideoTestWidget(),
      ),
      FFRoute(
        name: $whitelableapp_components_library_zjscap
            .QuestionsAndResponseTestPageWidget.routeName,
        path: $whitelableapp_components_library_zjscap
            .QuestionsAndResponseTestPageWidget.routePath,
        builder: (context, params) => $whitelableapp_components_library_zjscap
            .QuestionsAndResponseTestPageWidget(),
      ),
      FFRoute(
        name: $whitelableapp_components_library_zjscap
            .SlidersTestPageWidget.routeName,
        path: $whitelableapp_components_library_zjscap
            .SlidersTestPageWidget.routePath,
        builder: (context, params) =>
            $whitelableapp_components_library_zjscap.SlidersTestPageWidget(),
      ),
      FFRoute(
        name:
            $whitelableapp_components_library_zjscap.DarkModeBGWidget.routeName,
        path:
            $whitelableapp_components_library_zjscap.DarkModeBGWidget.routePath,
        builder: (context, params) =>
            $whitelableapp_components_library_zjscap.DarkModeBGWidget(),
      ),
      FFRoute(
        name:
            $whitelableapp_components_library_zjscap.ThemesTestWidget.routeName,
        path:
            $whitelableapp_components_library_zjscap.ThemesTestWidget.routePath,
        builder: (context, params) =>
            $whitelableapp_components_library_zjscap.ThemesTestWidget(),
      ),
      FFRoute(
        name:
            $whitelableapp_components_library_zjscap.AIBubblesWidget.routeName,
        path:
            $whitelableapp_components_library_zjscap.AIBubblesWidget.routePath,
        builder: (context, params) =>
            $whitelableapp_components_library_zjscap.AIBubblesWidget(),
      ),
      FFRoute(
        name: $whitelableapp_components_library_zjscap
            .TestResultWebViewWidget.routeName,
        path: $whitelableapp_components_library_zjscap
            .TestResultWebViewWidget.routePath,
        builder: (context, params) =>
            $whitelableapp_components_library_zjscap.TestResultWebViewWidget(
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
  );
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
  TransitionInfo get transitionInfo {
    final possibleKeys = [
      '__transition_info__',
      '__transition_info__whitelableapp_components_library_zjscap'
    ];
    for (final key in possibleKeys) {
      if (extraMap.containsKey(key)) {
        return extraMap[key] as TransitionInfo;
      }
    }
    return TransitionInfo.appDefault();
  }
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
