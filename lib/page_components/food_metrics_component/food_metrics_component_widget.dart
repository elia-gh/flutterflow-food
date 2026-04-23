import '/components/custom_date_range_picker_component/custom_date_range_picker_component_widget.dart';
import '/components/diary_subcontent_food_list/diary_subcontent_food_list_widget.dart';
import '/components/food_metrics_header/food_metrics_header_widget.dart';
import '/components/macronutrient_tile/macronutrient_tile_widget.dart';
import '/components/multiple_slider_bottomsheet/multiple_slider_bottomsheet_widget.dart';
import '/components/single_slider_bottomsheet/single_slider_bottomsheet_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:whitelableapp_components_library_zjscap/app_state.dart'
    as whitelableapp_components_library_zjscap_app_state;
import 'package:whitelableapp_components_library_zjscap/cards/useful_tip_metrics_card/useful_tip_metrics_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/custom_code/widgets/index.dart'
    as whitelableapp_components_library_zjscap_custom_widgets;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/custom_functions.dart'
    as whitelableapp_components_library_zjscap_functions;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:whitelableapp_components_library_zjscap/graphs/bar_graph/bar_graph_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/headers/calendar_header/calendar_header_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/tabs/tab/tab_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'food_metrics_component_model.dart';
export 'food_metrics_component_model.dart';

class FoodMetricsComponentWidget extends StatefulWidget {
  const FoodMetricsComponentWidget({
    super.key,
    this.header,
    this.micronutrientsUsefulTipsRedirectionAction,
  });

  final Widget Function()? header;
  final Future Function()? micronutrientsUsefulTipsRedirectionAction;

  @override
  State<FoodMetricsComponentWidget> createState() =>
      _FoodMetricsComponentWidgetState();
}

class _FoodMetricsComponentWidgetState
    extends State<FoodMetricsComponentWidget> {
  late FoodMetricsComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodMetricsComponentModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.selectedStartingDate = functions.getCurrentDateYYYYMMDD('1');
      _model.selectedEndingDate = functions.getCurrentDateYYYYMMDD('31');
      _model.selectedFormattedDateRange = '01 SEP - 30 SEP';
      safeSetState(() {});
    });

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

    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Expanded(
          child: Container(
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
                  padding:
                      EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 0.0),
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
                if (false)
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
                    child: wrapWithModel(
                      model: _model.foodMetricsHeaderModel,
                      updateCallback: () => safeSetState(() {}),
                      child: FoodMetricsHeaderWidget(
                        title: 'Precision Nutrition AI',
                        desc:
                            'This is an excellent choice! You can eat often, every day.',
                        onBack: () async {
                          context.safePop();
                        },
                        onRight: () async {
                          context.pushNamed(FoodDiaryWidget.routeName);
                        },
                        onLeft: () async {},
                      ),
                    ),
                  ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  child: whitelableapp_components_library_zjscap_util
                      .wrapWithModel(
                    model: _model.tabModel,
                    updateCallback: () => safeSetState(() {}),
                    child: whitelableapp_components_library_zjscap.TabWidget(
                      tabList: _model.metricTabs,
                      textColor: FlutterFlowTheme.of(context).primaryText,
                      initialSelectedTab: 'Food Ratings',
                      onTap: () async {
                        _model.selectedStartingDate =
                            functions.getCurrentDateYYYYMMDD('1');
                        _model.selectedEndingDate =
                            functions.getCurrentDateYYYYMMDD('31');
                        _model.selectedFormattedDateRange =
                            functions.formatDateRangeAsLabel(
                                functions.getCurrentDateYYYYMMDD('1'),
                                functions.getCurrentDateYYYYMMDD('31'))!;
                        safeSetState(() {});
                        _model.selectedTab = _model.tabModel.selectedTab!;
                        safeSetState(() {});
                        if (_model.tabModel.selectedTab == 'Diary') {
                          context.pushNamed(FoodDiaryWidget.routeName);
                        } else {
                          return;
                        }
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: Stack(
                    children: [
                      if (_model.selectedTab == 'Food Ratings')
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 10.0, 0.0, 0.0),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  FlutterFlowTheme.of(context)
                                      .bgGradientframeTop100,
                                  FlutterFlowTheme.of(context)
                                      .bgGradientframeBottom100
                                ],
                                stops: [0.0, 1.0],
                                begin: AlignmentDirectional(0.0, -1.0),
                                end: AlignmentDirectional(0, 1.0),
                              ),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(16.0),
                                topRight: Radius.circular(16.0),
                              ),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context)
                                    .strokeCardPrimary,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  20.0, 0.0, 20.0, 20.0),
                              child: SingleChildScrollView(
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Builder(
                                      builder: (context) => Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 20.0, 0.0, 0.0),
                                        child: InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            await showDialog(
                                              context: context,
                                              builder: (dialogContext) {
                                                return Dialog(
                                                  elevation: 0,
                                                  insetPadding: EdgeInsets.zero,
                                                  backgroundColor:
                                                      Colors.transparent,
                                                  alignment:
                                                      AlignmentDirectional(
                                                              0.0, 0.0)
                                                          .resolve(
                                                              Directionality.of(
                                                                  context)),
                                                  child:
                                                      CustomDateRangePickerComponentWidget(
                                                    initialStartDate:
                                                        DateTime.now()
                                                            .toIso8601String()
                                                            .split('T')[0],
                                                    initialEndDate: DateTime(
                                                            DateTime.now().year,
                                                            DateTime.now()
                                                                    .month +
                                                                1,
                                                            0)
                                                        .toIso8601String()
                                                        .split('T')[0],
                                                    minDate: '2025-01-01',
                                                    maxDate: '2025-12-31',
                                                    onDateRangeSelected:
                                                        (start, end) async {
                                                      _model.selectedFormattedDateRange =
                                                          whitelableapp_components_library_zjscap_functions
                                                              .formatDateRangeAsLabel(
                                                                  functions
                                                                      .convertDateTimeToString(
                                                                          start!),
                                                                  functions
                                                                      .convertDateTimeToString(
                                                                          end!))!;
                                                      safeSetState(() {});
                                                      _model.selectedStartingDate =
                                                          functions
                                                              .convertDateTimeToString(
                                                                  start);
                                                      _model.selectedEndingDate =
                                                          functions
                                                              .convertDateTimeToString(
                                                                  end);
                                                      safeSetState(() {});
                                                      Navigator.pop(context);
                                                    },
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                          child:
                                              whitelableapp_components_library_zjscap_util
                                                  .wrapWithModel(
                                            model: _model
                                                .daterangeCalendarHeaderModel1,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child:
                                                whitelableapp_components_library_zjscap
                                                    .CalendarHeaderWidget(
                                              text: valueOrDefault<String>(
                                                _model
                                                    .selectedFormattedDateRange,
                                                '01 SEP - 30 SEP',
                                              ),
                                              textFontSize: 16.0,
                                              textFontColor:
                                                  FlutterFlowTheme.of(context)
                                                      .textPrimary,
                                              leftButtonSize: 45.0,
                                              leftButtonIcon: FaIcon(
                                                FontAwesomeIcons.chevronLeft,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .iconSecondary,
                                                size: 16.0,
                                              ),
                                              rightButtonSize: 45.0,
                                              rightButtonIcon: FaIcon(
                                                FontAwesomeIcons.chevronRight,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .iconSecondary,
                                                size: 16.0,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 30.0, 0.0, 0.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Text(
                                            '90',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily: 'SF Pro Display',
                                                  fontSize: 60.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.normal,
                                                ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    10.0, 0.0, 0.0, 10.0),
                                            child: Text(
                                              '%',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        fontSize: 24.0,
                                                        letterSpacing: 0.0,
                                                        lineHeight: 1.4,
                                                      ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 8.0, 0.0, 0.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Excellent & Great Food',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily: 'SF Pro Display',
                                                  letterSpacing: 0.0,
                                                  lineHeight: 1.4,
                                                ),
                                          ),
                                          SizedBox(
                                            height: 15.0,
                                            child: VerticalDivider(
                                              thickness: 1.0,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .strokeSecondary,
                                            ),
                                          ),
                                          Text(
                                            _model.selectedStartingDate ==
                                                    _model.selectedEndingDate
                                                ? 'Extra'
                                                : _model
                                                    .selectedFormattedDateRange,
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily: 'SF Pro Display',
                                                  letterSpacing: 0.0,
                                                  lineHeight: 1.4,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if ((_model.selectedStartingDate !=
                                            _model.selectedEndingDate) &&
                                        (_model.selectedTab == 'Food Ratings'))
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 20.0, 0.0, 0.0),
                                        child: Container(
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            color: Color(0x00FFFFFF),
                                          ),
                                          child: Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    20.0, 30.0, 20.0, 0.0),
                                            child:
                                                whitelableapp_components_library_zjscap_util
                                                    .wrapWithModel(
                                              model: _model.barGraphModel1,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child:
                                                  whitelableapp_components_library_zjscap
                                                      .BarGraphWidget(
                                                graphColor1: FlutterFlowTheme
                                                        .of(context)
                                                    .graphBlueLinearGradient100,
                                                graphFillColor:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                graphColor2:
                                                    FlutterFlowTheme.of(context)
                                                        .foodGraphsDarkBlue100,
                                                graphColor3:
                                                    FlutterFlowTheme.of(context)
                                                        .graphsPurple100,
                                                xAxisValues:
                                                    _model.sampleXAxisValue,
                                                yAxisValues:
                                                    _model.sampleYAxisValue,
                                                yAxisLabels:
                                                    _model.sampleYAxisLabels,
                                                xAxisLabels: _model.weekString,
                                                yAxisValues2:
                                                    _model.sampleYAxisValue2,
                                                yAxisValues3:
                                                    _model.sampleYAxisValue3,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    if ((_model.selectedStartingDate ==
                                            _model.selectedEndingDate) &&
                                        (_model.selectedTab == 'Food Ratings'))
                                      Column(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 20.0, 0.0, 0.0),
                                            child: Container(
                                              width: double.infinity,
                                              height: 250.0,
                                              child:
                                                  whitelableapp_components_library_zjscap_custom_widgets
                                                      .CustomCircularGraph(
                                                width: double.infinity,
                                                height: 250.0,
                                                totalKcals: 100,
                                                proteinG: 10,
                                                carbsG: 50,
                                                fatsG: 30,
                                                isCaloriesVisible: false,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    if ((_model.selectedTab ==
                                            'Food Ratings') &&
                                        (_model.selectedStartingDate ==
                                            _model.selectedEndingDate))
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 20.0, 0.0, 0.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            wrapWithModel(
                                              model: _model
                                                  .diarySubcontentFoodListModel,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child:
                                                  DiarySubcontentFoodListWidget(
                                                leftIcon: Icon(
                                                  Icons.star_outline_rounded,
                                                  color: Color(0xFF455163),
                                                  size: 12.0,
                                                ),
                                                title: '75%',
                                                subtitle:
                                                    'Excellent & Great Food',
                                                isEditIconVisible: false,
                                                foodIdList: FFAppState()
                                                    .foodIdListSample,
                                                buttonAction: () async {},
                                                editIconAction: () async {},
                                                addFoodAction: () async {},
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 30.0, 0.0, 0.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Expanded(
                                            child:
                                                whitelableapp_components_library_zjscap_util
                                                    .wrapWithModel(
                                              model: _model
                                                  .usefulTipMetricsCardModel1,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child:
                                                  whitelableapp_components_library_zjscap
                                                      .UsefulTipMetricsCardWidget(
                                                borderRadius: 16.0,
                                                icon: Icon(
                                                  Icons.favorite_border,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .iconSecondary,
                                                  size: 12.0,
                                                ),
                                                label: '',
                                                sublabel:
                                                    'To increased more Excellent & Great food choices, make sure you are continue eating your top rated foods.',
                                                labelcolor:
                                                    FlutterFlowTheme.of(context)
                                                        .textPrimary,
                                                sublabelcolor:
                                                    FlutterFlowTheme.of(context)
                                                        .textSecondary,
                                                containerbgcolor:
                                                    FlutterFlowTheme.of(context)
                                                        .bGCardPrimary1,
                                                containerbordercolor:
                                                    FlutterFlowTheme.of(context)
                                                        .strokePrimary,
                                                innerPadding: 8.0,
                                                linkTitle:
                                                    'Check top rated foods',
                                                hasLabel: false,
                                                linkTextSize: 14.0,
                                                innerBorderColor:
                                                    FlutterFlowTheme.of(context)
                                                        .strokePrimary,
                                                containerbgcolor2:
                                                    FlutterFlowTheme.of(context)
                                                        .bGCardPrimary2,
                                                hasBorder: true,
                                                leadingButtonSize: 28.0,
                                                leadingButtonInnerPadding: 2.0,
                                                linkAction: () async {
                                                  await widget
                                                      .micronutrientsUsefulTipsRedirectionAction
                                                      ?.call();
                                                },
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      if (_model.selectedTab == 'Macronutrients')
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 10.0, 0.0, 0.0),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  FlutterFlowTheme.of(context)
                                      .bgGradientframeTop100,
                                  FlutterFlowTheme.of(context)
                                      .bgGradientframeBottom100
                                ],
                                stops: [0.0, 1.0],
                                begin: AlignmentDirectional(0.0, -1.0),
                                end: AlignmentDirectional(0, 1.0),
                              ),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(16.0),
                                topRight: Radius.circular(16.0),
                              ),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context)
                                    .strokeCardPrimary,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  20.0, 0.0, 20.0, 20.0),
                              child: SingleChildScrollView(
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Builder(
                                      builder: (context) => Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 20.0, 0.0, 0.0),
                                        child: InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            await showDialog(
                                              context: context,
                                              builder: (dialogContext) {
                                                return Dialog(
                                                  elevation: 0,
                                                  insetPadding: EdgeInsets.zero,
                                                  backgroundColor:
                                                      Colors.transparent,
                                                  alignment:
                                                      AlignmentDirectional(
                                                              0.0, 0.0)
                                                          .resolve(
                                                              Directionality.of(
                                                                  context)),
                                                  child:
                                                      CustomDateRangePickerComponentWidget(
                                                    initialStartDate:
                                                        DateTime.now()
                                                            .toIso8601String()
                                                            .split('T')[0],
                                                    initialEndDate: DateTime(
                                                            DateTime.now().year,
                                                            DateTime.now()
                                                                    .month +
                                                                1,
                                                            0)
                                                        .toIso8601String()
                                                        .split('T')[0],
                                                    minDate: '2025-01-01',
                                                    maxDate: '2025-12-31',
                                                    onDateRangeSelected:
                                                        (start, end) async {
                                                      _model.selectedFormattedDateRange =
                                                          functions.formatDateRangeAsLabel(
                                                              functions
                                                                  .convertDateTimeToString(
                                                                      start!),
                                                              functions
                                                                  .convertDateTimeToString(
                                                                      end!))!;
                                                      safeSetState(() {});
                                                      _model.selectedStartingDate =
                                                          functions
                                                              .convertDateTimeToString(
                                                                  start);
                                                      _model.selectedEndingDate =
                                                          functions
                                                              .convertDateTimeToString(
                                                                  end);
                                                      safeSetState(() {});
                                                      Navigator.pop(context);
                                                    },
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                          child:
                                              whitelableapp_components_library_zjscap_util
                                                  .wrapWithModel(
                                            model: _model
                                                .daterangeCalendarHeaderModel2,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child:
                                                whitelableapp_components_library_zjscap
                                                    .CalendarHeaderWidget(
                                              text: valueOrDefault<String>(
                                                _model
                                                    .selectedFormattedDateRange,
                                                '01 SEP - 30 SEP',
                                              ),
                                              textFontSize: 16.0,
                                              textFontColor:
                                                  FlutterFlowTheme.of(context)
                                                      .textPrimary,
                                              leftButtonSize: 45.0,
                                              leftButtonIcon: FaIcon(
                                                FontAwesomeIcons.chevronLeft,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .iconSecondary,
                                                size: 16.0,
                                              ),
                                              rightButtonSize: 45.0,
                                              rightButtonIcon: FaIcon(
                                                FontAwesomeIcons.chevronRight,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .iconSecondary,
                                                size: 16.0,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    if (_model.isCarbsScheduleDataVisible ==
                                        true)
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 30.0, 0.0, 0.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              '346',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        fontSize: 60.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                            ),
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      10.0, 0.0, 0.0, 10.0),
                                              child: Text(
                                                'G',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'SF Pro Display',
                                                          fontSize: 24.0,
                                                          letterSpacing: 0.0,
                                                          lineHeight: 1.4,
                                                        ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    if (_model.isCarbsScheduleDataVisible ??
                                        true)
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 8.0, 0.0, 0.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Opacity(
                                              opacity: 0.8,
                                              child: Text(
                                                'Daily Avg. Carbs',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'SF Pro Display',
                                                          letterSpacing: 0.0,
                                                        ),
                                              ),
                                            ),
                                            SizedBox(
                                              height: 15.0,
                                              child: VerticalDivider(
                                                thickness: 1.0,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .strokeTertiary,
                                              ),
                                            ),
                                            if ((_model.selectedStartingDate !=
                                                    _model
                                                        .selectedEndingDate) &&
                                                (_model.selectedTab ==
                                                    'Food Ratings'))
                                              Column(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                                20.0,
                                                                30.0,
                                                                20.0,
                                                                0.0),
                                                    child:
                                                        whitelableapp_components_library_zjscap_util
                                                            .wrapWithModel(
                                                      model:
                                                          _model.barGraphModel2,
                                                      updateCallback: () =>
                                                          safeSetState(() {}),
                                                      child:
                                                          whitelableapp_components_library_zjscap
                                                              .BarGraphWidget(
                                                        graphColor1:
                                                            Color(0xFF2FA9FF),
                                                        graphFillColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                        graphColor2:
                                                            Color(0xFF0D2155),
                                                        graphColor3:
                                                            Color(0xFF8353BE),
                                                        xAxisValues: _model
                                                            .sampleXAxisValue,
                                                        yAxisValues: _model
                                                            .sampleYAxisValue,
                                                        yAxisLabels: _model
                                                            .sampleYAxisLabels,
                                                        xAxisLabels:
                                                            _model.weekString,
                                                        yAxisValues2: _model
                                                            .sampleYAxisValue2,
                                                        yAxisValues3: _model
                                                            .sampleYAxisValue3,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            Opacity(
                                              opacity: 0.8,
                                              child: Text(
                                                'Goal: 325g',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'SF Pro Display',
                                                          letterSpacing: 0.0,
                                                        ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    if ((_model.selectedTab ==
                                            'Macronutrients') &&
                                        (_model.selectedEndingDate ==
                                            _model.selectedStartingDate))
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 20.0, 0.0, 0.0),
                                        child: InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            _model.isCarbsScheduleDataVisible =
                                                false;
                                            safeSetState(() {});
                                          },
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Container(
                                                width: double.infinity,
                                                height: 250.0,
                                                child:
                                                    whitelableapp_components_library_zjscap_custom_widgets
                                                        .CustomCircularGraph(
                                                  width: double.infinity,
                                                  height: 250.0,
                                                  totalKcals: 100,
                                                  proteinG: 10,
                                                  carbsG: 50,
                                                  fatsG: 30,
                                                  isCaloriesVisible: false,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    if ((_model.selectedTab ==
                                            'Macronutrients') &&
                                        (_model.selectedEndingDate !=
                                            _model.selectedStartingDate))
                                      InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          _model.isCarbsScheduleDataVisible =
                                              false;
                                          safeSetState(() {});
                                        },
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      20.0, 30.0, 20.0, 0.0),
                                              child:
                                                  whitelableapp_components_library_zjscap_util
                                                      .wrapWithModel(
                                                model: _model.barGraphModel3,
                                                updateCallback: () =>
                                                    safeSetState(() {}),
                                                child:
                                                    whitelableapp_components_library_zjscap
                                                        .BarGraphWidget(
                                                  graphColor1: FlutterFlowTheme
                                                          .of(context)
                                                      .graphBlueLinearGradient100,
                                                  graphFillColor:
                                                      Colors.transparent,
                                                  graphColor2: FlutterFlowTheme
                                                          .of(context)
                                                      .foodGraphsDarkBlue100,
                                                  graphColor3:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .graphsPurple100,
                                                  xAxisValues:
                                                      _model.sampleXAxisValue,
                                                  yAxisValues:
                                                      _model.sampleYAxisValue,
                                                  yAxisLabels:
                                                      _model.sampleYAxisLabels,
                                                  xAxisLabels:
                                                      _model.weekString,
                                                  yAxisValues2:
                                                      _model.sampleYAxisValue2,
                                                  yAxisValues3:
                                                      _model.sampleYAxisValue3,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    if (!_model.isCarbsScheduleDataVisible!)
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 30.0, 0.0, 0.0),
                                        child: InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            _model.isCarbsScheduleDataVisible =
                                                true;
                                            safeSetState(() {});
                                          },
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Expanded(
                                                child: Container(
                                                  width: 100.0,
                                                  height: 160.0,
                                                  decoration: BoxDecoration(
                                                    boxShadow: [
                                                      BoxShadow(
                                                        blurRadius: 16.0,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .dropShadowM,
                                                        offset: Offset(
                                                          4.0,
                                                          4.0,
                                                        ),
                                                        spreadRadius: 0.0,
                                                      )
                                                    ],
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bGCardPrimary1,
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bGCardPrimary2
                                                      ],
                                                      stops: [0.0, 1.0],
                                                      begin:
                                                          AlignmentDirectional(
                                                              -1.0, 0.0),
                                                      end: AlignmentDirectional(
                                                          1.0, 0),
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16.0),
                                                    border: Border.all(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bGCardSubcard1,
                                                      width: 2.0,
                                                    ),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                                15.0,
                                                                15.0,
                                                                15.0,
                                                                15.0),
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      children: [
                                                        Container(
                                                          width:
                                                              MediaQuery.sizeOf(
                                                                          context)
                                                                      .width *
                                                                  0.38,
                                                          decoration:
                                                              BoxDecoration(),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Container(
                                                                width: double
                                                                    .infinity,
                                                                height: 30.0,
                                                                decoration:
                                                                    BoxDecoration(),
                                                              ),
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Material(
                                                                    color: Colors
                                                                        .transparent,
                                                                    elevation:
                                                                        0.0,
                                                                    shape:
                                                                        const CircleBorder(),
                                                                    child:
                                                                        Container(
                                                                      width:
                                                                          10.0,
                                                                      height:
                                                                          10.0,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        gradient:
                                                                            LinearGradient(
                                                                          colors: [
                                                                            FlutterFlowTheme.of(context).graphBlueLinearGradient0,
                                                                            FlutterFlowTheme.of(context).graphBlueLinearGradient100
                                                                          ],
                                                                          stops: [
                                                                            0.0,
                                                                            1.0
                                                                          ],
                                                                          begin: AlignmentDirectional(
                                                                              0.0,
                                                                              -1.0),
                                                                          end: AlignmentDirectional(
                                                                              0,
                                                                              1.0),
                                                                        ),
                                                                        shape: BoxShape
                                                                            .circle,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Text(
                                                                    'Carbohydrates',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'SF Pro Display',
                                                                          fontSize:
                                                                              14.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.normal,
                                                                        ),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    width:
                                                                        10.0)),
                                                              ),
                                                              Divider(
                                                                thickness: 1.0,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .strokeSecondary,
                                                              ),
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Material(
                                                                    color: Colors
                                                                        .transparent,
                                                                    elevation:
                                                                        0.0,
                                                                    shape:
                                                                        const CircleBorder(),
                                                                    child:
                                                                        Container(
                                                                      width:
                                                                          10.0,
                                                                      height:
                                                                          10.0,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        gradient:
                                                                            LinearGradient(
                                                                          colors: [
                                                                            FlutterFlowTheme.of(context).graphsPurple0,
                                                                            FlutterFlowTheme.of(context).graphsPurple100
                                                                          ],
                                                                          stops: [
                                                                            0.0,
                                                                            1.0
                                                                          ],
                                                                          begin: AlignmentDirectional(
                                                                              0.0,
                                                                              -1.0),
                                                                          end: AlignmentDirectional(
                                                                              0,
                                                                              1.0),
                                                                        ),
                                                                        shape: BoxShape
                                                                            .circle,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Text(
                                                                    'Fats',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'SF Pro Display',
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.normal,
                                                                        ),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    width:
                                                                        10.0)),
                                                              ),
                                                              Divider(
                                                                thickness: 1.0,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .strokeSecondary,
                                                              ),
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Material(
                                                                    color: Colors
                                                                        .transparent,
                                                                    elevation:
                                                                        0.0,
                                                                    shape:
                                                                        const CircleBorder(),
                                                                    child:
                                                                        Container(
                                                                      width:
                                                                          10.0,
                                                                      height:
                                                                          10.0,
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        gradient:
                                                                            LinearGradient(
                                                                          colors: [
                                                                            FlutterFlowTheme.of(context).foodGraphsDarkBlue100,
                                                                            FlutterFlowTheme.of(context).foodGraphsDarkBlue100
                                                                          ],
                                                                          stops: [
                                                                            0.0,
                                                                            1.0
                                                                          ],
                                                                          begin: AlignmentDirectional(
                                                                              0.0,
                                                                              -1.0),
                                                                          end: AlignmentDirectional(
                                                                              0,
                                                                              1.0),
                                                                        ),
                                                                        shape: BoxShape
                                                                            .circle,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Text(
                                                                    'Protein',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'SF Pro Display',
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.normal,
                                                                        ),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    width:
                                                                        10.0)),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Container(
                                                          width:
                                                              MediaQuery.sizeOf(
                                                                          context)
                                                                      .width *
                                                                  0.15,
                                                          decoration:
                                                              BoxDecoration(),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Container(
                                                                width: double
                                                                    .infinity,
                                                                height: 30.0,
                                                                decoration:
                                                                    BoxDecoration(),
                                                                child: Opacity(
                                                                  opacity: 0.6,
                                                                  child: Text(
                                                                    'TOTAL',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'SF Pro Display',
                                                                          color:
                                                                              FlutterFlowTheme.of(context).textPrimary,
                                                                          fontSize:
                                                                              12.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.normal,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ),
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Text(
                                                                    '39%',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'SF Pro Display',
                                                                          fontSize:
                                                                              14.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.normal,
                                                                        ),
                                                                  ),
                                                                ],
                                                              ),
                                                              Divider(
                                                                thickness: 1.0,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .strokeSecondary,
                                                              ),
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Text(
                                                                    '31%',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'SF Pro Display',
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.normal,
                                                                        ),
                                                                  ),
                                                                ],
                                                              ),
                                                              Divider(
                                                                thickness: 1.0,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .strokeSecondary,
                                                              ),
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                children: [
                                                                  Text(
                                                                    '30%',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'SF Pro Display',
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.normal,
                                                                        ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Container(
                                                          width:
                                                              MediaQuery.sizeOf(
                                                                          context)
                                                                      .width *
                                                                  0.25,
                                                          decoration:
                                                              BoxDecoration(),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Container(
                                                                width: double
                                                                    .infinity,
                                                                height: 30.0,
                                                                decoration:
                                                                    BoxDecoration(),
                                                                child: Opacity(
                                                                  opacity: 0.6,
                                                                  child: Text(
                                                                    'GOAL',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'SF Pro Display',
                                                                          color:
                                                                              FlutterFlowTheme.of(context).textPrimary,
                                                                          fontSize:
                                                                              12.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.normal,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ),
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                children: [
                                                                  Text(
                                                                    '45-50%',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'SF Pro Display',
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.normal,
                                                                        ),
                                                                  ),
                                                                  Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            8.0,
                                                                            0.0),
                                                                    child: Icon(
                                                                      Icons
                                                                          .arrow_forward_ios_rounded,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .iconTertiary,
                                                                      size: 9.0,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              Divider(
                                                                thickness: 1.0,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .strokeSecondary,
                                                              ),
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                children: [
                                                                  Text(
                                                                    '25-30%',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'SF Pro Display',
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.normal,
                                                                        ),
                                                                  ),
                                                                  Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            8.0,
                                                                            0.0),
                                                                    child: Icon(
                                                                      Icons
                                                                          .arrow_forward_ios_rounded,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .iconTertiary,
                                                                      size: 9.0,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              Divider(
                                                                thickness: 1.0,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .strokeSecondary,
                                                              ),
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                children: [
                                                                  Text(
                                                                    '15-20%',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          fontFamily:
                                                                              'SF Pro Display',
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.normal,
                                                                        ),
                                                                  ),
                                                                  Padding(
                                                                    padding: EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            8.0,
                                                                            0.0),
                                                                    child: Icon(
                                                                      Icons
                                                                          .arrow_forward_ios_rounded,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .iconTertiary,
                                                                      size: 9.0,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    if (_model.isCarbsScheduleDataVisible ??
                                        true)
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 20.0, 0.0, 0.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          0.42,
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bGCardPrimary1,
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bGCardPrimary2
                                                      ],
                                                      stops: [0.0, 1.0],
                                                      begin:
                                                          AlignmentDirectional(
                                                              -1.0, 0.0),
                                                      end: AlignmentDirectional(
                                                          1.0, 0),
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                    border: Border.all(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .strokePrimary,
                                                      width: 1.0,
                                                    ),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(16.0, 8.0,
                                                                16.0, 12.0),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Container(
                                                              width: 40.0,
                                                              height: 40.0,
                                                              decoration:
                                                                  BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                                border:
                                                                    Border.all(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .strokeTertiary,
                                                                  width: 1.0,
                                                                ),
                                                              ),
                                                              child: Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        0.0,
                                                                        0.0),
                                                                child:
                                                                    Container(
                                                                  width: 32.0,
                                                                  height: 32.0,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    boxShadow: [
                                                                      BoxShadow(
                                                                        blurRadius:
                                                                            4.0,
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .dropShadowS2,
                                                                        offset:
                                                                            Offset(
                                                                          2.0,
                                                                          2.0,
                                                                        ),
                                                                        spreadRadius:
                                                                            0.0,
                                                                      )
                                                                    ],
                                                                    gradient:
                                                                        LinearGradient(
                                                                      colors: [
                                                                        FlutterFlowTheme.of(context)
                                                                            .bGPopupGradientTop,
                                                                        FlutterFlowTheme.of(context)
                                                                            .bGPopupGradientBottom
                                                                      ],
                                                                      stops: [
                                                                        0.0,
                                                                        1.0
                                                                      ],
                                                                      begin: AlignmentDirectional(
                                                                          0.0,
                                                                          -1.0),
                                                                      end: AlignmentDirectional(
                                                                          0,
                                                                          1.0),
                                                                    ),
                                                                    shape: BoxShape
                                                                        .circle,
                                                                  ),
                                                                  child: Icon(
                                                                    Icons
                                                                        .wb_sunny_outlined,
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .iconSecondary,
                                                                    size: 16.0,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            Text(
                                                              'Breakfast',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    fontFamily:
                                                                        'SF Pro Display',
                                                                    fontSize:
                                                                        16.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal,
                                                                  ),
                                                            ),
                                                          ].divide(SizedBox(
                                                              width: 8.0)),
                                                        ),
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .end,
                                                          children: [
                                                            Text(
                                                              '36 %',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    fontFamily:
                                                                        'SF Pro Display',
                                                                    fontSize:
                                                                        32.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal,
                                                                  ),
                                                            ),
                                                            Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          5.0),
                                                              child: Text(
                                                                'CARBS',
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      fontFamily:
                                                                          'SF Pro Display',
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      fontSize:
                                                                          10.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .normal,
                                                                    ),
                                                              ),
                                                            ),
                                                          ].divide(SizedBox(
                                                              width: 8.0)),
                                                        ),
                                                      ].divide(SizedBox(
                                                          height: 20.0)),
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          0.42,
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bGCardPrimary1,
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bGCardPrimary2
                                                      ],
                                                      stops: [0.0, 1.0],
                                                      begin:
                                                          AlignmentDirectional(
                                                              -1.0, 0.0),
                                                      end: AlignmentDirectional(
                                                          1.0, 0),
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                    border: Border.all(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .strokePrimary,
                                                      width: 1.0,
                                                    ),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(16.0, 8.0,
                                                                16.0, 12.0),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Container(
                                                              width: 40.0,
                                                              height: 40.0,
                                                              decoration:
                                                                  BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                                border:
                                                                    Border.all(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .strokeTertiary,
                                                                  width: 1.0,
                                                                ),
                                                              ),
                                                              child: Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        0.0,
                                                                        0.0),
                                                                child:
                                                                    Container(
                                                                  width: 32.0,
                                                                  height: 32.0,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    boxShadow: [
                                                                      BoxShadow(
                                                                        blurRadius:
                                                                            4.0,
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .dropShadowS2,
                                                                        offset:
                                                                            Offset(
                                                                          2.0,
                                                                          2.0,
                                                                        ),
                                                                        spreadRadius:
                                                                            0.0,
                                                                      )
                                                                    ],
                                                                    gradient:
                                                                        LinearGradient(
                                                                      colors: [
                                                                        FlutterFlowTheme.of(context)
                                                                            .bGPopupGradientTop,
                                                                        FlutterFlowTheme.of(context)
                                                                            .bGPopupGradientBottom
                                                                      ],
                                                                      stops: [
                                                                        0.0,
                                                                        1.0
                                                                      ],
                                                                      begin: AlignmentDirectional(
                                                                          0.0,
                                                                          -1.0),
                                                                      end: AlignmentDirectional(
                                                                          0,
                                                                          1.0),
                                                                    ),
                                                                    shape: BoxShape
                                                                        .circle,
                                                                  ),
                                                                  child: Icon(
                                                                    Icons
                                                                        .wb_sunny_outlined,
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .iconSecondary,
                                                                    size: 16.0,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            Text(
                                                              'Lunch',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    fontFamily:
                                                                        'SF Pro Display',
                                                                    fontSize:
                                                                        16.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal,
                                                                  ),
                                                            ),
                                                          ].divide(SizedBox(
                                                              width: 8.0)),
                                                        ),
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .end,
                                                          children: [
                                                            Text(
                                                              '29 %',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    fontFamily:
                                                                        'SF Pro Display',
                                                                    fontSize:
                                                                        32.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal,
                                                                  ),
                                                            ),
                                                            Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          5.0),
                                                              child: Text(
                                                                'CARBS',
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      fontFamily:
                                                                          'SF Pro Display',
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      fontSize:
                                                                          10.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .normal,
                                                                    ),
                                                              ),
                                                            ),
                                                          ].divide(SizedBox(
                                                              width: 8.0)),
                                                        ),
                                                      ].divide(SizedBox(
                                                          height: 20.0)),
                                                    ),
                                                  ),
                                                ),
                                              ].divide(SizedBox(width: 12.0)),
                                            ),
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          0.42,
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bGCardPrimary1,
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bGCardPrimary2
                                                      ],
                                                      stops: [0.0, 1.0],
                                                      begin:
                                                          AlignmentDirectional(
                                                              -1.0, 0.0),
                                                      end: AlignmentDirectional(
                                                          1.0, 0),
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                    border: Border.all(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .strokePrimary,
                                                      width: 1.0,
                                                    ),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(16.0, 8.0,
                                                                16.0, 12.0),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Container(
                                                              width: 40.0,
                                                              height: 40.0,
                                                              decoration:
                                                                  BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                                border:
                                                                    Border.all(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .strokeTertiary,
                                                                  width: 1.0,
                                                                ),
                                                              ),
                                                              child: Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        0.0,
                                                                        0.0),
                                                                child:
                                                                    Container(
                                                                  width: 32.0,
                                                                  height: 32.0,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    boxShadow: [
                                                                      BoxShadow(
                                                                        blurRadius:
                                                                            4.0,
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .dropShadowS2,
                                                                        offset:
                                                                            Offset(
                                                                          2.0,
                                                                          2.0,
                                                                        ),
                                                                        spreadRadius:
                                                                            0.0,
                                                                      )
                                                                    ],
                                                                    gradient:
                                                                        LinearGradient(
                                                                      colors: [
                                                                        FlutterFlowTheme.of(context)
                                                                            .bGPopupGradientTop,
                                                                        FlutterFlowTheme.of(context)
                                                                            .bGPopupGradientBottom
                                                                      ],
                                                                      stops: [
                                                                        0.0,
                                                                        1.0
                                                                      ],
                                                                      begin: AlignmentDirectional(
                                                                          0.0,
                                                                          -1.0),
                                                                      end: AlignmentDirectional(
                                                                          0,
                                                                          1.0),
                                                                    ),
                                                                    shape: BoxShape
                                                                        .circle,
                                                                  ),
                                                                  child: Icon(
                                                                    Icons
                                                                        .mode_night_outlined,
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .iconSecondary,
                                                                    size: 16.0,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            Text(
                                                              'Dinner',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    fontFamily:
                                                                        'SF Pro Display',
                                                                    fontSize:
                                                                        16.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal,
                                                                  ),
                                                            ),
                                                          ].divide(SizedBox(
                                                              width: 8.0)),
                                                        ),
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .end,
                                                          children: [
                                                            Text(
                                                              '36 %',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    fontFamily:
                                                                        'SF Pro Display',
                                                                    fontSize:
                                                                        32.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal,
                                                                  ),
                                                            ),
                                                            Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          5.0),
                                                              child: Text(
                                                                'CARBS',
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      fontFamily:
                                                                          'SF Pro Display',
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      fontSize:
                                                                          10.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .normal,
                                                                    ),
                                                              ),
                                                            ),
                                                          ].divide(SizedBox(
                                                              width: 8.0)),
                                                        ),
                                                      ].divide(SizedBox(
                                                          height: 20.0)),
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  width:
                                                      MediaQuery.sizeOf(context)
                                                              .width *
                                                          0.42,
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bGCardPrimary1,
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bGCardPrimary2
                                                      ],
                                                      stops: [0.0, 1.0],
                                                      begin:
                                                          AlignmentDirectional(
                                                              -1.0, 0.0),
                                                      end: AlignmentDirectional(
                                                          1.0, 0),
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                    border: Border.all(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .strokePrimary,
                                                      width: 1.0,
                                                    ),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(16.0, 8.0,
                                                                16.0, 12.0),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Container(
                                                              width: 40.0,
                                                              height: 40.0,
                                                              decoration:
                                                                  BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                                border:
                                                                    Border.all(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .strokeTertiary,
                                                                  width: 1.0,
                                                                ),
                                                              ),
                                                              child: Align(
                                                                alignment:
                                                                    AlignmentDirectional(
                                                                        0.0,
                                                                        0.0),
                                                                child:
                                                                    Container(
                                                                  width: 32.0,
                                                                  height: 32.0,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    boxShadow: [
                                                                      BoxShadow(
                                                                        blurRadius:
                                                                            4.0,
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .dropShadowS2,
                                                                        offset:
                                                                            Offset(
                                                                          2.0,
                                                                          2.0,
                                                                        ),
                                                                        spreadRadius:
                                                                            0.0,
                                                                      )
                                                                    ],
                                                                    gradient:
                                                                        LinearGradient(
                                                                      colors: [
                                                                        FlutterFlowTheme.of(context)
                                                                            .bGPopupGradientTop,
                                                                        FlutterFlowTheme.of(context)
                                                                            .bGPopupGradientBottom
                                                                      ],
                                                                      stops: [
                                                                        0.0,
                                                                        1.0
                                                                      ],
                                                                      begin: AlignmentDirectional(
                                                                          0.0,
                                                                          -1.0),
                                                                      end: AlignmentDirectional(
                                                                          0,
                                                                          1.0),
                                                                    ),
                                                                    shape: BoxShape
                                                                        .circle,
                                                                  ),
                                                                  child: Icon(
                                                                    Icons
                                                                        .cookie_outlined,
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .iconSecondary,
                                                                    size: 16.0,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            Text(
                                                              'Snacks',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    fontFamily:
                                                                        'SF Pro Display',
                                                                    fontSize:
                                                                        16.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal,
                                                                  ),
                                                            ),
                                                          ].divide(SizedBox(
                                                              width: 8.0)),
                                                        ),
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .end,
                                                          children: [
                                                            Text(
                                                              '29 %',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    fontFamily:
                                                                        'SF Pro Display',
                                                                    fontSize:
                                                                        32.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal,
                                                                  ),
                                                            ),
                                                            Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          5.0),
                                                              child: Text(
                                                                'CARBS',
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      fontFamily:
                                                                          'SF Pro Display',
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      fontSize:
                                                                          10.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .normal,
                                                                    ),
                                                              ),
                                                            ),
                                                          ].divide(SizedBox(
                                                              width: 8.0)),
                                                        ),
                                                      ].divide(SizedBox(
                                                          height: 20.0)),
                                                    ),
                                                  ),
                                                ),
                                              ].divide(SizedBox(width: 12.0)),
                                            ),
                                          ].divide(SizedBox(height: 10.0)),
                                        ),
                                      ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 20.0, 0.0, 0.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Expanded(
                                            child:
                                                whitelableapp_components_library_zjscap_util
                                                    .wrapWithModel(
                                              model: _model
                                                  .usefulTipMetricsCardModel2,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child:
                                                  whitelableapp_components_library_zjscap
                                                      .UsefulTipMetricsCardWidget(
                                                borderRadius: 16.0,
                                                icon: Icon(
                                                  Icons.favorite_border,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .iconSecondary,
                                                  size: 12.0,
                                                ),
                                                label: '',
                                                sublabel:
                                                    'To increased more Excellent & Great food choices, make sure you adjust your macros.',
                                                labelcolor:
                                                    FlutterFlowTheme.of(context)
                                                        .textPrimary,
                                                sublabelcolor:
                                                    FlutterFlowTheme.of(context)
                                                        .textSecondary,
                                                containerbgcolor:
                                                    FlutterFlowTheme.of(context)
                                                        .bGCardPrimary1,
                                                containerbordercolor:
                                                    FlutterFlowTheme.of(context)
                                                        .strokePrimary,
                                                innerPadding: 8.0,
                                                linkTitle:
                                                    'Adjust macro filters',
                                                hasLabel: false,
                                                linkTextSize: 14.0,
                                                innerBorderColor:
                                                    FlutterFlowTheme.of(context)
                                                        .strokePrimary,
                                                containerbgcolor2:
                                                    FlutterFlowTheme.of(context)
                                                        .bGCardPrimary2,
                                                hasBorder: true,
                                                leadingButtonSize: 28.0,
                                                leadingButtonInnerPadding: 2.0,
                                                linkAction: () async {
                                                  await showModalBottomSheet(
                                                    isScrollControlled: true,
                                                    backgroundColor:
                                                        Colors.transparent,
                                                    enableDrag: false,
                                                    context: context,
                                                    builder: (context) {
                                                      return Padding(
                                                        padding: MediaQuery
                                                            .viewInsetsOf(
                                                                context),
                                                        child:
                                                            MultipleSliderBottomsheetWidget(
                                                          containerLabel:
                                                              'Adjust Macros',
                                                          buttonLabel: 'Done',
                                                          containerRadius: 16.0,
                                                          containerInnerPadding:
                                                              16.0,
                                                          labelFontSize: 20.0,
                                                          buttonWidth: 64.0,
                                                          buttonHeight: 36.0,
                                                          onTapSaveAction:
                                                              () async {
                                                            Navigator.pop(
                                                                context);
                                                          },
                                                          onTapResetAction:
                                                              () async {
                                                            Navigator.pop(
                                                                context);
                                                          },
                                                        ),
                                                      );
                                                    },
                                                  ).then((value) =>
                                                      safeSetState(() {}));
                                                },
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      if (_model.selectedTab == 'Micronutrients')
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 10.0, 0.0, 0.0),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  FlutterFlowTheme.of(context)
                                      .bgGradientframeTop100,
                                  FlutterFlowTheme.of(context)
                                      .bgGradientframeBottom100
                                ],
                                stops: [0.0, 1.0],
                                begin: AlignmentDirectional(0.0, -1.0),
                                end: AlignmentDirectional(0, 1.0),
                              ),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(16.0),
                                topRight: Radius.circular(16.0),
                              ),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context)
                                    .strokeCardPrimary,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  20.0, 0.0, 20.0, 20.0),
                              child: SingleChildScrollView(
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Builder(
                                      builder: (context) => Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 20.0, 0.0, 0.0),
                                        child: InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            await showDialog(
                                              context: context,
                                              builder: (dialogContext) {
                                                return Dialog(
                                                  elevation: 0,
                                                  insetPadding: EdgeInsets.zero,
                                                  backgroundColor:
                                                      Colors.transparent,
                                                  alignment:
                                                      AlignmentDirectional(
                                                              0.0, 0.0)
                                                          .resolve(
                                                              Directionality.of(
                                                                  context)),
                                                  child:
                                                      CustomDateRangePickerComponentWidget(
                                                    initialStartDate:
                                                        DateTime.now()
                                                            .toIso8601String()
                                                            .split('T')[0],
                                                    initialEndDate: DateTime(
                                                            DateTime.now().year,
                                                            DateTime.now()
                                                                    .month +
                                                                1,
                                                            0)
                                                        .toIso8601String()
                                                        .split('T')[0],
                                                    minDate: '2025-01-01',
                                                    maxDate: '2025-12-31',
                                                    onDateRangeSelected:
                                                        (start, end) async {
                                                      _model.selectedFormattedDateRange =
                                                          functions.formatDateRangeAsLabel(
                                                              functions
                                                                  .convertDateTimeToString(
                                                                      start!),
                                                              functions
                                                                  .convertDateTimeToString(
                                                                      end!))!;
                                                      safeSetState(() {});
                                                      _model.selectedStartingDate =
                                                          functions
                                                              .convertDateTimeToString(
                                                                  start);
                                                      _model.selectedEndingDate =
                                                          functions
                                                              .convertDateTimeToString(
                                                                  end);
                                                      safeSetState(() {});
                                                      Navigator.pop(context);
                                                    },
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                          child:
                                              whitelableapp_components_library_zjscap_util
                                                  .wrapWithModel(
                                            model: _model
                                                .daterangeCalendarHeaderModel3,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child:
                                                whitelableapp_components_library_zjscap
                                                    .CalendarHeaderWidget(
                                              text: _model
                                                  .selectedFormattedDateRange,
                                              textFontSize: 16.0,
                                              textFontColor:
                                                  FlutterFlowTheme.of(context)
                                                      .textPrimary,
                                              leftButtonSize: 45.0,
                                              leftButtonIcon: FaIcon(
                                                FontAwesomeIcons.chevronLeft,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .iconSecondary,
                                                size: 16.0,
                                              ),
                                              rightButtonSize: 45.0,
                                              rightButtonIcon: FaIcon(
                                                FontAwesomeIcons.chevronRight,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .iconSecondary,
                                                size: 16.0,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      height: 330.0,
                                      decoration: BoxDecoration(),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 30.0, 0.0, 0.0),
                                        child: Builder(
                                          builder: (context) {
                                            final microNutrientsDataVar = functions
                                                    .mapToTitleValueArray(
                                                        FFAppState()
                                                            .micronutrientsSampleData)
                                                    ?.toList() ??
                                                [];

                                            return SingleChildScrollView(
                                              primary: false,
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                children: List.generate(
                                                    microNutrientsDataVar
                                                        .length,
                                                    (microNutrientsDataVarIndex) {
                                                  final microNutrientsDataVarItem =
                                                      microNutrientsDataVar[
                                                          microNutrientsDataVarIndex];
                                                  return MacronutrientTileWidget(
                                                    key: Key(
                                                        'Keyqkd_${microNutrientsDataVarIndex}_of_${microNutrientsDataVar.length}'),
                                                    label: getJsonField(
                                                      microNutrientsDataVarItem,
                                                      r'''$.title''',
                                                    ).toString(),
                                                    value: getJsonField(
                                                      microNutrientsDataVarItem,
                                                      r'''$.value''',
                                                    ).toString(),
                                                  );
                                                }).divide(
                                                    SizedBox(height: 5.0)),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 30.0, 0.0, 0.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Expanded(
                                            child:
                                                whitelableapp_components_library_zjscap_util
                                                    .wrapWithModel(
                                              model: _model
                                                  .usefulTipMetricsCardModel3,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child:
                                                  whitelableapp_components_library_zjscap
                                                      .UsefulTipMetricsCardWidget(
                                                borderRadius: 16.0,
                                                icon: Icon(
                                                  Icons.favorite_border,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .iconSecondary,
                                                  size: 12.0,
                                                ),
                                                label: '',
                                                sublabel:
                                                    'To increased more Excellent & Great food choices, make sure you are continue eating your top rated foods.',
                                                labelcolor:
                                                    FlutterFlowTheme.of(context)
                                                        .textPrimary,
                                                sublabelcolor:
                                                    FlutterFlowTheme.of(context)
                                                        .textSecondary,
                                                containerbgcolor:
                                                    FlutterFlowTheme.of(context)
                                                        .bGCardPrimary1,
                                                containerbordercolor:
                                                    FlutterFlowTheme.of(context)
                                                        .strokePrimary,
                                                innerPadding: 8.0,
                                                linkTitle:
                                                    'Check top rated foods',
                                                hasLabel: false,
                                                linkTextSize: 14.0,
                                                innerBorderColor:
                                                    FlutterFlowTheme.of(context)
                                                        .strokePrimary,
                                                containerbgcolor2:
                                                    FlutterFlowTheme.of(context)
                                                        .bGCardPrimary2,
                                                hasBorder: true,
                                                leadingButtonSize: 28.0,
                                                leadingButtonInnerPadding: 2.0,
                                                linkAction: () async {
                                                  await widget
                                                      .micronutrientsUsefulTipsRedirectionAction
                                                      ?.call();
                                                },
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      if (_model.selectedTab == 'Calories')
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 10.0, 0.0, 0.0),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  FlutterFlowTheme.of(context)
                                      .bgGradientframeTop100,
                                  FlutterFlowTheme.of(context)
                                      .bgGradientframeBottom100
                                ],
                                stops: [0.0, 1.0],
                                begin: AlignmentDirectional(0.0, -1.0),
                                end: AlignmentDirectional(0, 1.0),
                              ),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(16.0),
                                topRight: Radius.circular(16.0),
                              ),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context)
                                    .strokeCardPrimary,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  20.0, 0.0, 20.0, 20.0),
                              child: SingleChildScrollView(
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Builder(
                                      builder: (context) => Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 20.0, 0.0, 0.0),
                                        child: InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            await showDialog(
                                              context: context,
                                              builder: (dialogContext) {
                                                return Dialog(
                                                  elevation: 0,
                                                  insetPadding: EdgeInsets.zero,
                                                  backgroundColor:
                                                      Colors.transparent,
                                                  alignment:
                                                      AlignmentDirectional(
                                                              0.0, 0.0)
                                                          .resolve(
                                                              Directionality.of(
                                                                  context)),
                                                  child:
                                                      CustomDateRangePickerComponentWidget(
                                                    initialStartDate:
                                                        DateTime.now()
                                                            .toIso8601String()
                                                            .split('T')[0],
                                                    initialEndDate: DateTime(
                                                            DateTime.now().year,
                                                            DateTime.now()
                                                                    .month +
                                                                1,
                                                            0)
                                                        .toIso8601String()
                                                        .split('T')[0],
                                                    minDate: '2025-01-01',
                                                    maxDate: '2025-12-31',
                                                    onDateRangeSelected:
                                                        (start, end) async {
                                                      _model.selectedFormattedDateRange =
                                                          functions.formatDateRangeAsLabel(
                                                              functions
                                                                  .convertDateTimeToString(
                                                                      start!),
                                                              functions
                                                                  .convertDateTimeToString(
                                                                      end!))!;
                                                      safeSetState(() {});
                                                      _model.selectedStartingDate =
                                                          functions
                                                              .convertDateTimeToString(
                                                                  start);
                                                      _model.selectedEndingDate =
                                                          functions
                                                              .convertDateTimeToString(
                                                                  end);
                                                      safeSetState(() {});
                                                      Navigator.pop(context);
                                                    },
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                          child:
                                              whitelableapp_components_library_zjscap_util
                                                  .wrapWithModel(
                                            model: _model
                                                .daterangeCalendarHeaderModel4,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child:
                                                whitelableapp_components_library_zjscap
                                                    .CalendarHeaderWidget(
                                              text: _model
                                                  .selectedFormattedDateRange,
                                              textFontSize: 16.0,
                                              textFontColor:
                                                  FlutterFlowTheme.of(context)
                                                      .textPrimary,
                                              leftButtonSize: 45.0,
                                              leftButtonIcon: FaIcon(
                                                FontAwesomeIcons.chevronLeft,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .iconSecondary,
                                                size: 16.0,
                                              ),
                                              rightButtonSize: 45.0,
                                              rightButtonIcon: FaIcon(
                                                FontAwesomeIcons.chevronRight,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .iconSecondary,
                                                size: 16.0,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 30.0, 0.0, 0.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Text(
                                            _model.selectedStartingDate ==
                                                    _model.selectedEndingDate
                                                ? '459'
                                                : '2,483',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily: 'SF Pro Display',
                                                  fontSize: 60.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.normal,
                                                ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    10.0, 0.0, 0.0, 10.0),
                                            child: Text(
                                              'KCAL',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        fontSize: 24.0,
                                                        letterSpacing: 0.0,
                                                      ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 8.0, 0.0, 0.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Opacity(
                                            opacity: 0.8,
                                            child: Text(
                                              'Excellent & Great Food',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        letterSpacing: 0.0,
                                                      ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 15.0,
                                            child: VerticalDivider(
                                              thickness: 2.0,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .strokeSecondary,
                                            ),
                                          ),
                                          Opacity(
                                            opacity: 0.8,
                                            child: Text(
                                              'Extra',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        letterSpacing: 0.0,
                                                      ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if ((_model.selectedTab == 'Calories') &&
                                        (_model.selectedEndingDate ==
                                            _model.selectedStartingDate))
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 20.0, 0.0, 0.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Container(
                                              width: double.infinity,
                                              height: 250.0,
                                              child:
                                                  whitelableapp_components_library_zjscap_custom_widgets
                                                      .CustomCircularGraph(
                                                width: double.infinity,
                                                height: 250.0,
                                                totalKcals: 100,
                                                proteinG: 10,
                                                carbsG: 50,
                                                fatsG: 30,
                                                isCaloriesVisible: false,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    if ((_model.selectedTab == 'Calories') &&
                                        (_model.selectedEndingDate !=
                                            _model.selectedStartingDate))
                                      Column(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    20.0, 30.0, 20.0, 0.0),
                                            child:
                                                whitelableapp_components_library_zjscap_util
                                                    .wrapWithModel(
                                              model: _model.barGraphModel4,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child:
                                                  whitelableapp_components_library_zjscap
                                                      .BarGraphWidget(
                                                graphColor1: FlutterFlowTheme
                                                        .of(context)
                                                    .graphBlueLinearGradient100,
                                                graphFillColor:
                                                    Colors.transparent,
                                                graphColor2:
                                                    FlutterFlowTheme.of(context)
                                                        .graphDarkBlue100,
                                                graphColor3:
                                                    FlutterFlowTheme.of(context)
                                                        .graphsPurple100,
                                                xAxisValues:
                                                    _model.sampleXAxisValue,
                                                yAxisValues:
                                                    _model.sampleYAxisValue,
                                                yAxisLabels:
                                                    _model.sampleYAxisLabels,
                                                xAxisLabels: _model.weekString,
                                                yAxisValues2:
                                                    _model.sampleYAxisValue2,
                                                yAxisValues3:
                                                    _model.sampleYAxisValue3,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 25.0, 0.0, 0.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Expanded(
                                            child:
                                                whitelableapp_components_library_zjscap_util
                                                    .wrapWithModel(
                                              model: _model
                                                  .usefulTipMetricsCardModel4,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child:
                                                  whitelableapp_components_library_zjscap
                                                      .UsefulTipMetricsCardWidget(
                                                borderRadius: 16.0,
                                                icon: Icon(
                                                  Icons.bar_chart,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .iconSecondary,
                                                  size: 12.0,
                                                ),
                                                label: '',
                                                sublabel: _model
                                                            .selectedStartingDate ==
                                                        _model
                                                            .selectedEndingDate
                                                    ? 'Your calories intake is  95% of daily goal. Make sure you are eating top rated foods to achieve your goal. '
                                                    : 'This week you consumed 150 calories less than your current weekly average.',
                                                labelcolor:
                                                    FlutterFlowTheme.of(context)
                                                        .textPrimary,
                                                sublabelcolor:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                containerbgcolor:
                                                    FlutterFlowTheme.of(context)
                                                        .bGCardPrimary1,
                                                containerbordercolor:
                                                    FlutterFlowTheme.of(context)
                                                        .strokePrimary,
                                                innerPadding: 8.0,
                                                linkTitle:
                                                    'Check your food choices',
                                                hasLabel: false,
                                                linkTextSize: 14.0,
                                                innerBorderColor:
                                                    FlutterFlowTheme.of(context)
                                                        .strokePrimary,
                                                containerbgcolor2:
                                                    FlutterFlowTheme.of(context)
                                                        .bGCardPrimary2,
                                                hasBorder: true,
                                                leadingButtonSize: 28.0,
                                                leadingButtonInnerPadding: 2.0,
                                                linkAction: () async {
                                                  await showModalBottomSheet(
                                                    isScrollControlled: true,
                                                    backgroundColor:
                                                        Colors.transparent,
                                                    enableDrag: false,
                                                    context: context,
                                                    builder: (context) {
                                                      return Padding(
                                                        padding: MediaQuery
                                                            .viewInsetsOf(
                                                                context),
                                                        child:
                                                            SingleSliderBottomsheetWidget(
                                                          containerLabel:
                                                              'Calories Setting',
                                                          buttonLabel: 'Done',
                                                          containerInnerPadding:
                                                              16.0,
                                                          labelFontSize: 20.0,
                                                          buttonWidth: 64.0,
                                                          buttonHeight: 36.0,
                                                          containerRadius: 16.0,
                                                          title: 'Daily Goal',
                                                          subtitle: '',
                                                          rightTitle:
                                                              '2500 kcal',
                                                          initialValue: 1000.0,
                                                          maxValue: 2500.0,
                                                          isSubtitleVisible:
                                                              true,
                                                          dividerLabel: '',
                                                          onTapSaveAction:
                                                              () async {
                                                            Navigator.pop(
                                                                context);
                                                          },
                                                          onChanged:
                                                              () async {},
                                                        ),
                                                      );
                                                    },
                                                  ).then((value) =>
                                                      safeSetState(() {}));
                                                },
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ].divide(SizedBox(height: 10.0)),
            ),
          ),
        ),
      ],
    );
  }
}
