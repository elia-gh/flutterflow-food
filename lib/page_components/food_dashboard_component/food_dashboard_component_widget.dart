import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:whitelableapp_components_library_zjscap/app_state.dart'
    as whitelableapp_components_library_zjscap_app_state;
import 'package:whitelableapp_components_library_zjscap/cards/food_dash_card/food_dash_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/food_dashboard_list_tile/food_dashboard_list_tile_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/food_dashboard_tile_whitelabel/food_dashboard_tile_whitelabel_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/track_dash_card_with_image/track_dash_card_with_image_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'food_dashboard_component_model.dart';
export 'food_dashboard_component_model.dart';

class FoodDashboardComponentWidget extends StatefulWidget {
  const FoodDashboardComponentWidget({
    super.key,
    this.header,
  });

  final Widget Function()? header;

  @override
  State<FoodDashboardComponentWidget> createState() =>
      _FoodDashboardComponentWidgetState();
}

class _FoodDashboardComponentWidgetState
    extends State<FoodDashboardComponentWidget> {
  late FoodDashboardComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodDashboardComponentModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();
    context
        .watch<whitelableapp_components_library_zjscap_app_state.FFAppState>();

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).bGGradientTop2,
            FlutterFlowTheme.of(context).bGGradientBottom2
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(0.0, -1.0),
          end: AlignmentDirectional(0, 1.0),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  child: Builder(builder: (_) {
                    return widget.header != null
                        ? widget.header!()
                        : SizedBox.shrink();
                  }),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          context.pushNamed(
                            FoodChronoWidget.routeName,
                            extra: <String, dynamic>{
                              '__transition_info__': TransitionInfo(
                                hasTransition: true,
                                transitionType: PageTransitionType.leftToRight,
                                duration: Duration(milliseconds: 300),
                              ),
                            },
                          );
                        },
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                FlutterFlowTheme.of(context).buttonPrimary1,
                                FlutterFlowTheme.of(context).buttonPrimary2
                              ],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(-1.0, 0.0),
                              end: AlignmentDirectional(1.0, 0),
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(
                              color: Color(0x4CFFFFFF),
                              width: 2.0,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Text(
                                            dateTimeFormat(
                                                "Hm", getCurrentTimestamp),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily: 'SF Pro Display',
                                                  color: Colors.white,
                                                  fontSize: 40.0,
                                                  letterSpacing: 0.0,
                                                ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 5.0),
                                            child: Text(
                                              dateTimeFormat(
                                                  "a", getCurrentTimestamp),
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        color: Colors.white,
                                                        fontSize: 16.0,
                                                        letterSpacing: 0.0,
                                                      ),
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 4.0)),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                            child: Image.asset(
                                              'assets/images/apple_icon.png',
                                              width: 20.0,
                                              height: 20.0,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          Text(
                                            'Great time to eat snack!',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily: 'SF Pro Display',
                                                  color: Color(0xCCFFFFFF),
                                                  letterSpacing: 0.0,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  Icons.chevron_right,
                                  color: Colors.white,
                                  size: 24.0,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Expanded(
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                context.pushNamed(
                                  FoodGuideListWidget.routeName,
                                  extra: <String, dynamic>{
                                    '__transition_info__': TransitionInfo(
                                      hasTransition: true,
                                      transitionType:
                                          PageTransitionType.leftToRight,
                                      duration: Duration(milliseconds: 300),
                                    ),
                                  },
                                );
                              },
                              child:
                                  whitelableapp_components_library_zjscap_util
                                      .wrapWithModel(
                                model: _model.foodDashboardTileWhitelabelModel1,
                                updateCallback: () => safeSetState(() {}),
                                child: whitelableapp_components_library_zjscap
                                    .FoodDashboardTileWhitelabelWidget(
                                  icon: Icon(
                                    FFIcons.kchefhat,
                                    color: FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                    size: 16.0,
                                  ),
                                  label: 'Food Guide',
                                  height: 92.0,
                                  width: 109.0,
                                  containerBorderColor:
                                      FlutterFlowTheme.of(context)
                                          .strokePrimary,
                                  containerColor1: FlutterFlowTheme.of(context)
                                      .bGCardPrimary1,
                                  containerColor2: FlutterFlowTheme.of(context)
                                      .bGCardPrimary2,
                                  buttonBorderColor:
                                      FlutterFlowTheme.of(context)
                                          .strokeButtonSecondary,
                                  buttonColor1: FlutterFlowTheme.of(context)
                                      .bGPopupGradientTop,
                                  buttonColor2: FlutterFlowTheme.of(context)
                                      .bGPopupGradientBottom,
                                  containerGradientDegrees: 270.0,
                                  labelColor:
                                      FlutterFlowTheme.of(context).textPrimary,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                context.pushNamed(
                                  FoodPreparationWidget.routeName,
                                  extra: <String, dynamic>{
                                    '__transition_info__': TransitionInfo(
                                      hasTransition: true,
                                      transitionType:
                                          PageTransitionType.leftToRight,
                                      duration: Duration(milliseconds: 300),
                                    ),
                                  },
                                );
                              },
                              child:
                                  whitelableapp_components_library_zjscap_util
                                      .wrapWithModel(
                                model: _model.foodDashboardTileWhitelabelModel2,
                                updateCallback: () => safeSetState(() {}),
                                child: whitelableapp_components_library_zjscap
                                    .FoodDashboardTileWhitelabelWidget(
                                  icon: Icon(
                                    Icons.fastfood_outlined,
                                    color: FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                    size: 16.0,
                                  ),
                                  label: 'Preparation',
                                  height: 92.0,
                                  width: 109.0,
                                  containerBorderColor:
                                      FlutterFlowTheme.of(context)
                                          .strokePrimary,
                                  containerColor1: FlutterFlowTheme.of(context)
                                      .bGCardPrimary1,
                                  containerColor2: FlutterFlowTheme.of(context)
                                      .bGCardPrimary2,
                                  buttonBorderColor:
                                      FlutterFlowTheme.of(context)
                                          .strokeButtonSecondary,
                                  buttonColor1: FlutterFlowTheme.of(context)
                                      .bGPopupGradientTop,
                                  buttonColor2: FlutterFlowTheme.of(context)
                                      .bGPopupGradientBottom,
                                  containerGradientDegrees: 270.0,
                                  labelColor:
                                      FlutterFlowTheme.of(context).textPrimary,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                context.pushNamed(
                                  FoodDiaryWidget.routeName,
                                  extra: <String, dynamic>{
                                    '__transition_info__': TransitionInfo(
                                      hasTransition: true,
                                      transitionType:
                                          PageTransitionType.leftToRight,
                                      duration: Duration(milliseconds: 300),
                                    ),
                                  },
                                );
                              },
                              child:
                                  whitelableapp_components_library_zjscap_util
                                      .wrapWithModel(
                                model: _model.foodDashboardTileWhitelabelModel3,
                                updateCallback: () => safeSetState(() {}),
                                child: whitelableapp_components_library_zjscap
                                    .FoodDashboardTileWhitelabelWidget(
                                  icon: FaIcon(
                                    FontAwesomeIcons.carrot,
                                    color: FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                    size: 16.0,
                                  ),
                                  label: 'Food Planner',
                                  height: 92.0,
                                  width: 109.0,
                                  containerBorderColor:
                                      FlutterFlowTheme.of(context)
                                          .strokePrimary,
                                  containerColor1: FlutterFlowTheme.of(context)
                                      .bGCardPrimary1,
                                  containerColor2: FlutterFlowTheme.of(context)
                                      .bGCardPrimary2,
                                  buttonBorderColor:
                                      FlutterFlowTheme.of(context)
                                          .strokeButtonSecondary,
                                  buttonColor1: FlutterFlowTheme.of(context)
                                      .bGPopupGradientTop,
                                  buttonColor2: FlutterFlowTheme.of(context)
                                      .bGPopupGradientBottom,
                                  containerGradientDegrees: 270.0,
                                  labelColor:
                                      FlutterFlowTheme.of(context).textPrimary,
                                ),
                              ),
                            ),
                          ),
                        ].divide(SizedBox(width: 8.0)),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Expanded(
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                context.pushNamed(
                                  FoodRecipesListWidget.routeName,
                                  extra: <String, dynamic>{
                                    '__transition_info__': TransitionInfo(
                                      hasTransition: true,
                                      transitionType:
                                          PageTransitionType.leftToRight,
                                      duration: Duration(milliseconds: 300),
                                    ),
                                  },
                                );
                              },
                              child:
                                  whitelableapp_components_library_zjscap_util
                                      .wrapWithModel(
                                model: _model.trackDashCardWithImageModel,
                                updateCallback: () => safeSetState(() {}),
                                child: whitelableapp_components_library_zjscap
                                    .TrackDashCardWithImageWidget(
                                  title: 'Recipes',
                                  description: 'Fuel your body',
                                  image:
                                      'https://plus.unsplash.com/premium_photo-1667807521536-bc35c8d8b64b?q=80&w=1740&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                                  itemSpacing: 12.0,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Expanded(
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                context.pushNamed(
                                  FoodListWidget.routeName,
                                  extra: <String, dynamic>{
                                    '__transition_info__': TransitionInfo(
                                      hasTransition: true,
                                      transitionType:
                                          PageTransitionType.leftToRight,
                                      duration: Duration(milliseconds: 300),
                                    ),
                                  },
                                );
                              },
                              child:
                                  whitelableapp_components_library_zjscap_util
                                      .wrapWithModel(
                                model: _model.foodDashboardListTileModel1,
                                updateCallback: () => safeSetState(() {}),
                                child: whitelableapp_components_library_zjscap
                                    .FoodDashboardListTileWidget(
                                  trailingIcon: Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    color: FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                    size: 16.0,
                                  ),
                                  label: 'Food List',
                                  containerBorderColor:
                                      FlutterFlowTheme.of(context)
                                          .strokePrimary,
                                  containerColor1: FlutterFlowTheme.of(context)
                                      .bGCardPrimary1,
                                  containerColor2: FlutterFlowTheme.of(context)
                                      .bGCardPrimary2,
                                  containerGradientDegrees: 270.0,
                                  listLabel1: 'Avocado',
                                  listLabel2: 'Avocado',
                                  listLabel3: 'Avocado',
                                  listBulletColor1:
                                      FlutterFlowTheme.of(context).green300,
                                  listBulletColor2:
                                      FlutterFlowTheme.of(context).red400,
                                  listBulletColor3:
                                      FlutterFlowTheme.of(context).green300,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                context.pushNamed(
                                  FoodShoppingBasketWidget.routeName,
                                  extra: <String, dynamic>{
                                    '__transition_info__': TransitionInfo(
                                      hasTransition: true,
                                      transitionType:
                                          PageTransitionType.leftToRight,
                                      duration: Duration(milliseconds: 300),
                                    ),
                                  },
                                );
                              },
                              child:
                                  whitelableapp_components_library_zjscap_util
                                      .wrapWithModel(
                                model: _model.foodDashboardListTileModel2,
                                updateCallback: () => safeSetState(() {}),
                                child: whitelableapp_components_library_zjscap
                                    .FoodDashboardListTileWidget(
                                  trailingIcon: Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    color: FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                    size: 16.0,
                                  ),
                                  label: 'Shopping List',
                                  containerBorderColor:
                                      FlutterFlowTheme.of(context)
                                          .strokePrimary,
                                  containerColor1: FlutterFlowTheme.of(context)
                                      .bGCardPrimary1,
                                  containerColor2: FlutterFlowTheme.of(context)
                                      .bGCardPrimary2,
                                  containerGradientDegrees: 270.0,
                                  listLabel1: 'Avocado',
                                  listLabel2: 'Avocado',
                                  listLabel3: 'Avocado',
                                  listBulletColor1:
                                      FlutterFlowTheme.of(context).green300,
                                  listBulletColor2:
                                      FlutterFlowTheme.of(context).amber300,
                                  listBulletColor3:
                                      FlutterFlowTheme.of(context).green300,
                                ),
                              ),
                            ),
                          ),
                        ].divide(SizedBox(width: 8.0)),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Expanded(
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                context.pushNamed(
                                  FoodMetricsWidget.routeName,
                                  extra: <String, dynamic>{
                                    '__transition_info__': TransitionInfo(
                                      hasTransition: true,
                                      transitionType:
                                          PageTransitionType.leftToRight,
                                      duration: Duration(milliseconds: 300),
                                    ),
                                  },
                                );
                              },
                              child:
                                  whitelableapp_components_library_zjscap_util
                                      .wrapWithModel(
                                model: _model.foodDashCardModel,
                                updateCallback: () => safeSetState(() {}),
                                child: whitelableapp_components_library_zjscap
                                    .FoodDashCardWidget(
                                  title: 'Food Diary',
                                  percentage: getJsonField(
                                    FFAppState().foodDiaryCard,
                                    r'''$.percentage''',
                                  ).toString(),
                                  status: valueOrDefault<String>(
                                    getJsonField(
                                      FFAppState().foodDiaryCard,
                                      r'''$.status''',
                                    )?.toString(),
                                    'EXCELLENT & GREAT FOOD',
                                  ),
                                  borderColor: FlutterFlowTheme.of(context)
                                      .strokePrimary,
                                  containerColor1: FlutterFlowTheme.of(context)
                                      .bGCardPrimary1,
                                  containerColor2: FlutterFlowTheme.of(context)
                                      .bGCardPrimary2,
                                  showTrailingIcon: true,
                                  showLeadingButtonIcon: false,
                                  leadingButtonIcon: null,
                                  trailingIcon: Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    color: FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                    size: 16.0,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ].divide(SizedBox(width: 8.0)),
                      ),
                    ].divide(SizedBox(height: 16.0)),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
