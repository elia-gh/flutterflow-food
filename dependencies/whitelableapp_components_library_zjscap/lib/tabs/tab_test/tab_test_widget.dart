import '/badges/badge_progress_bar/badge_progress_bar_widget.dart';
import '/badges/badge_progress_bar_small/badge_progress_bar_small_widget.dart';
import '/badges/circle_badge_percentage/circle_badge_percentage_widget.dart';
import '/badges/simple_badge/simple_badge_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/tabs/tab/tab_widget.dart';
import '/tabs/tab_dropdown/tab_dropdown_widget.dart';
import '/tabs/tab_icons/tab_icons_widget.dart';
import '/tabs/tab_item/tab_item_widget.dart';
import '/tooltips/tooltip_item/tooltip_item_widget.dart';
import 'dart:ui';
import 'package:aligned_tooltip/aligned_tooltip.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'tab_test_model.dart';
export 'tab_test_model.dart';

class TabTestWidget extends StatefulWidget {
  const TabTestWidget({super.key});

  static String routeName = 'TabTest';
  static String routePath = '/tabTest';
  static void maybeSetRouteName(String? updatedRouteName) =>
      routeName = updatedRouteName ?? routeName;
  static void maybeSetRoutePath(String? updatedRoutePath) =>
      routePath = updatedRoutePath ?? routePath;

  @override
  State<TabTestWidget> createState() => _TabTestWidgetState();
}

class _TabTestWidgetState extends State<TabTestWidget> {
  late TabTestModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TabTestModel());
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
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          automaticallyImplyLeading: false,
          title: Text(
            'Page Title',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  fontFamily: 'SF Pro Display',
                  package: 'whitelableapp_components_library_zjscap',
                  color: Colors.white,
                  fontSize: 22.0,
                  letterSpacing: 0.0,
                ),
          ),
          actions: [],
          centerTitle: false,
          elevation: 2.0,
        ),
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                wrapWithModel(
                  model: _model.tabModel,
                  updateCallback: () => safeSetState(() {}),
                  updateOnChange: true,
                  child: TabWidget(
                    tabList: _model.tabs,
                    textColor: FlutterFlowTheme.of(context).textPrimary,
                    onTap: () async {},
                  ),
                ),
                Builder(
                  builder: (context) {
                    if (_model.tabModel.selectedTab == 'Tab active') {
                      return Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          wrapWithModel(
                            model: _model.simpleBadgeModel,
                            updateCallback: () => safeSetState(() {}),
                            child: SimpleBadgeWidget(
                              bgcolor: FlutterFlowTheme.of(context).colorsBlue,
                              fontcolor: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              fontsize: 12.0,
                              xPadding: 16.0,
                              yPadding: 8.0,
                              icon: FaIcon(
                                FontAwesomeIcons.solidCircle,
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                size: 6.0,
                              ),
                              label: 'Insight',
                              showIcon: true,
                            ),
                          ),
                        ].divide(SizedBox(width: 6.0)),
                      );
                    } else if (_model.tabModel.selectedTab ==
                        'Tab default 1 ') {
                      return Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            wrapWithModel(
                              model: _model.badgeProgressBarSmallModel1,
                              updateCallback: () => safeSetState(() {}),
                              child: BadgeProgressBarSmallWidget(
                                progress: 100.0,
                                value: 'Excellent',
                                barColor:
                                    FlutterFlowTheme.of(context).badgeGreen,
                                bgColor: Colors.transparent,
                              ),
                            ),
                            wrapWithModel(
                              model: _model.badgeProgressBarSmallModel2,
                              updateCallback: () => safeSetState(() {}),
                              child: BadgeProgressBarSmallWidget(
                                progress: 47.0,
                                value: 'Sometimes',
                                barColor:
                                    FlutterFlowTheme.of(context).warningText,
                                bgColor: FlutterFlowTheme.of(context)
                                    .progressLightOrange,
                              ),
                            ),
                            wrapWithModel(
                              model: _model.badgeProgressBarSmallModel3,
                              updateCallback: () => safeSetState(() {}),
                              child: BadgeProgressBarSmallWidget(
                                progress: 17.0,
                                value: 'Avoid',
                                barColor:
                                    FlutterFlowTheme.of(context).progressAvoid,
                                bgColor: FlutterFlowTheme.of(context)
                                    .progressAvoidLight,
                              ),
                            ),
                          ].divide(SizedBox(height: 8.0)),
                        ),
                      );
                    } else {
                      return Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            wrapWithModel(
                              model: _model.badgeProgressBarModel1,
                              updateCallback: () => safeSetState(() {}),
                              child: BadgeProgressBarWidget(
                                progress: 87.0,
                                value: 'Excellent',
                                barColor:
                                    FlutterFlowTheme.of(context).badgeGreen,
                              ),
                            ),
                            wrapWithModel(
                              model: _model.badgeProgressBarModel2,
                              updateCallback: () => safeSetState(() {}),
                              child: BadgeProgressBarWidget(
                                progress: 47.0,
                                value: 'Sometimes',
                                barColor:
                                    FlutterFlowTheme.of(context).warningText,
                              ),
                            ),
                            wrapWithModel(
                              model: _model.badgeProgressBarModel3,
                              updateCallback: () => safeSetState(() {}),
                              child: BadgeProgressBarWidget(
                                progress: 17.0,
                                value: 'Avoid',
                                barColor: FlutterFlowTheme.of(context).error,
                              ),
                            ),
                          ].divide(SizedBox(height: 8.0)),
                        ),
                      );
                    }
                  },
                ),
                wrapWithModel(
                  model: _model.tabDropdownModel,
                  updateCallback: () => safeSetState(() {}),
                  child: TabDropdownWidget(
                    tabList: _model.tabs,
                    bgColor: FlutterFlowTheme.of(context).secondaryBackground,
                    textColor: FlutterFlowTheme.of(context).textPrimary,
                    icon: Icon(
                      Icons.keyboard_arrow_down_sharp,
                      color: FlutterFlowTheme.of(context).iconSecondaryColor,
                      size: 20.0,
                    ),
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    wrapWithModel(
                      model: _model.circleBadgePercentageModel1,
                      updateCallback: () => safeSetState(() {}),
                      child: CircleBadgePercentageWidget(
                        progress: 87.0,
                        value: 'Excellent',
                        type: 'medium',
                      ),
                    ),
                    wrapWithModel(
                      model: _model.circleBadgePercentageModel2,
                      updateCallback: () => safeSetState(() {}),
                      child: CircleBadgePercentageWidget(
                        progress: 47.0,
                        value: 'Sometimes',
                        type: 'small',
                      ),
                    ),
                    wrapWithModel(
                      model: _model.circleBadgePercentageModel3,
                      updateCallback: () => safeSetState(() {}),
                      child: CircleBadgePercentageWidget(
                        progress: 17.0,
                        value: 'Avoid',
                        type: 'small',
                      ),
                    ),
                  ].divide(SizedBox(width: 10.0)),
                ),
                Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AlignedTooltip(
                        content: Padding(
                          padding: EdgeInsets.all(4.0),
                          child: TooltipItemWidget(
                            listOfItems: FFAppState().testData,
                          ),
                        ),
                        offset: 4.0,
                        preferredDirection: AxisDirection.down,
                        borderRadius: BorderRadius.circular(8.0),
                        backgroundColor:
                            FlutterFlowTheme.of(context).secondaryBackground,
                        elevation: 4.0,
                        tailBaseWidth: 24.0,
                        tailLength: 12.0,
                        waitDuration: Duration(milliseconds: 100),
                        showDuration: Duration(milliseconds: 1500),
                        triggerMode: TooltipTriggerMode.tap,
                        child: Container(
                          width: MediaQuery.sizeOf(context).width * 0.2,
                          height: 40.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).warning,
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Text(
                            'Tap me',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: FlutterFlowTheme.of(context)
                                      .primaryBackground,
                                  letterSpacing: 0.0,
                                ),
                          ),
                        ),
                      ),
                      AlignedTooltip(
                        content: Padding(
                          padding: EdgeInsets.all(4.0),
                          child: TooltipItemWidget(
                            listOfItems: FFAppState().testData,
                          ),
                        ),
                        offset: 4.0,
                        preferredDirection: AxisDirection.down,
                        borderRadius: BorderRadius.circular(8.0),
                        backgroundColor:
                            FlutterFlowTheme.of(context).secondaryBackground,
                        elevation: 4.0,
                        tailBaseWidth: 24.0,
                        tailLength: 12.0,
                        waitDuration: Duration(milliseconds: 100),
                        showDuration: Duration(milliseconds: 1500),
                        triggerMode: TooltipTriggerMode.tap,
                        child: Container(
                          width: MediaQuery.sizeOf(context).width * 0.2,
                          height: 40.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).warning,
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Text(
                            'Tap me',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: FlutterFlowTheme.of(context)
                                      .primaryBackground,
                                  letterSpacing: 0.0,
                                ),
                          ),
                        ),
                      ),
                      AlignedTooltip(
                        content: Padding(
                          padding: EdgeInsets.all(4.0),
                          child: TooltipItemWidget(
                            listOfItems: FFAppState().testData,
                          ),
                        ),
                        offset: 4.0,
                        preferredDirection: AxisDirection.down,
                        borderRadius: BorderRadius.circular(8.0),
                        backgroundColor:
                            FlutterFlowTheme.of(context).secondaryBackground,
                        elevation: 4.0,
                        tailBaseWidth: 24.0,
                        tailLength: 12.0,
                        waitDuration: Duration(milliseconds: 100),
                        showDuration: Duration(milliseconds: 1500),
                        triggerMode: TooltipTriggerMode.tap,
                        child: Container(
                          width: MediaQuery.sizeOf(context).width * 0.2,
                          height: 40.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).warning,
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Text(
                            'Tap me',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: FlutterFlowTheme.of(context)
                                      .primaryBackground,
                                  letterSpacing: 0.0,
                                ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                wrapWithModel(
                  model: _model.tabIconsModel1,
                  updateCallback: () => safeSetState(() {}),
                  updateOnChange: true,
                  child: TabIconsWidget(
                    icon: FaIcon(
                      FontAwesomeIcons.questionCircle,
                      color: _model.tabIconsModel1.selectedTab == 'question'
                          ? FlutterFlowTheme.of(context).iconPrimary
                          : FlutterFlowTheme.of(context).iconTertiaryColor,
                      size: 20.0,
                    ),
                    bgColor: FlutterFlowTheme.of(context).secondaryBackground,
                    iconValue: 'question',
                    selectedTab: () async {
                      _model.selectedTab = 'question';
                      safeSetState(() {});
                    },
                  ),
                ),
                wrapWithModel(
                  model: _model.tabIconsModel2,
                  updateCallback: () => safeSetState(() {}),
                  updateOnChange: true,
                  child: TabIconsWidget(
                    icon: Icon(
                      Icons.shopping_cart_outlined,
                      color: _model.tabIconsModel2.selectedTab == 'cart'
                          ? FlutterFlowTheme.of(context).iconPrimary
                          : FlutterFlowTheme.of(context).iconTertiaryColor,
                      size: 20.0,
                    ),
                    bgColor: FlutterFlowTheme.of(context).secondaryBackground,
                    iconValue: 'cart',
                    selectedTab: () async {
                      _model.selectedTab = 'cart';
                      safeSetState(() {});
                    },
                  ),
                ),
                Flexible(
                  child: Builder(
                    builder: (context) {
                      final tab = _model.tabs.toList();

                      return Row(
                        mainAxisSize: MainAxisSize.max,
                        children: List.generate(tab.length, (tabIndex) {
                          final tabItem = tab[tabIndex];
                          return TabItemWidget(
                            key: Key('Keyoam_${tabIndex}_of_${tab.length}'),
                            tabItem: tabItem,
                            bgColor: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            textColor: FlutterFlowTheme.of(context).textPrimary,
                            hasBg: true,
                            tabHeight: 34.0,
                          );
                        }),
                      );
                    },
                  ),
                ),
              ].divide(SizedBox(height: 12.0)),
            ),
          ),
        ),
      ),
    );
  }
}
