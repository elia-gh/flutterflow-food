import '/backend/api_requests/api_calls.dart';
import '/components/diary_subcontent_food_list/diary_subcontent_food_list_widget.dart';
import '/components/diary_subcontent_header/diary_subcontent_header_widget.dart';
import '/components/single_slider_bottomsheet/single_slider_bottomsheet_widget.dart';
import '/components/time_picker/time_picker_widget.dart';
import '/components/water_diary_header/water_diary_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:whitelableapp_components_library_zjscap/app_state.dart'
    as whitelableapp_components_library_zjscap_app_state;
import 'package:whitelableapp_components_library_zjscap/buttons/button/tertiary_button_with_icon/tertiary_button_with_icon_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/filters/single_list_custom_filter/single_list_custom_filter_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:whitelableapp_components_library_zjscap/pickers/weekview_date_picker/weekview_date_picker_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/subcard/subcard_xl_water_settings/subcard_xl_water_settings_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/tooltips/horizontal_tooltip_legend_stats/horizontal_tooltip_legend_stats_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'food_diary_component_model.dart';
export 'food_diary_component_model.dart';

class FoodDiaryComponentWidget extends StatefulWidget {
  const FoodDiaryComponentWidget({
    super.key,
    this.calories,
    this.header,
    this.addFoodAction,
    this.addFromEmptyListAction,
  });

  final String? calories;
  final Widget Function()? header;
  final Future Function(
      int? foodId,
      String? calories,
      String? image,
      String? foodTitle,
      String ingredients,
      String minutes,
      String servings,
      bool isPhotoUploaded)? addFoodAction;
  final Future Function()? addFromEmptyListAction;

  @override
  State<FoodDiaryComponentWidget> createState() =>
      _FoodDiaryComponentWidgetState();
}

class _FoodDiaryComponentWidgetState extends State<FoodDiaryComponentWidget> {
  late FoodDiaryComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodDiaryComponentModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.dateList = await actions.getThisWeekDayNumbers();
      _model.datesList = _model.dateList!.toList().cast<String>();
      safeSetState(() {});
      _model.selectedDate = functions.getDateToday();
      safeSetState(() {});
      await Future.wait([
        Future(() async {
          _model.foodDiaryListPerDate =
              await FoodDiaryGroup.listFoodDiaryPerDateCall.call(
            date: functions.getCurrentDateYYYYMMDD(_model.selectedDate),
          );

          FFAppState().FoodDiaryListPerDate =
              FoodDiaryGroup.listFoodDiaryPerDateCall
                  .foodDiaryList(
                    (_model.foodDiaryListPerDate?.jsonBody ?? ''),
                  )!
                  .toList()
                  .cast<dynamic>();
          safeSetState(() {});
        }),
        Future(() async {
          _model.foodMealTimeListResult2 =
              await FoodDiaryGroup.getFoodDiaryChronoCall.call();

          _model.breakfastTime = (String input) {
            return input.contains(":") ? input : input + ":00";
          }(getJsonField(
            (_model.foodMealTimeListResult2?.jsonBody ?? ''),
            r'''$.Breakfast.from''',
          ).toString());
          _model.morningSnackTime = (String input) {
            return input.contains(":") ? input : input + ":00";
          }(getJsonField(
            (_model.foodMealTimeListResult2?.jsonBody ?? ''),
            r'''$["Morning Snack"].from''',
          ).toString());
          _model.lunchTime = (String input) {
            return input.contains(":") ? input : input + ":00";
          }(getJsonField(
            (_model.foodMealTimeListResult2?.jsonBody ?? ''),
            r'''$.Lunch.from''',
          ).toString());
          _model.dinnerTime = getJsonField(
            (_model.foodMealTimeListResult2?.jsonBody ?? ''),
            r'''$.Dinner.from''',
          ).toString();
          _model.afternoonSnackTime = getJsonField(
            (_model.foodMealTimeListResult2?.jsonBody ?? ''),
            r'''$["Afternoon Snack"].from''',
          ).toString();
          safeSetState(() {});
        }),
      ]);
      _model.getWaterIntakeResult2 =
          await FoodDiaryGroup.getWaterIntakePerDateCall.call(
        date: _model.selectedDate,
      );

      await Future.wait([
        Future(() async {
          _model.diaryGoalsList2 =
              await FoodDiaryGroup.getUserDiaryGoalsCall.call();

          _model.foodGoal = getJsonField(
            (_model.diaryGoalsList2?.jsonBody ?? ''),
            r'''$''',
          );
          safeSetState(() {});
        }),
      ]);
      if ((_model.getWaterIntakeResult2?.succeeded ?? true)) {
        _model.currentWaterIntakePerDate = getJsonField(
          (_model.getWaterIntakeResult2?.jsonBody ?? ''),
          r'''$.mls''',
        ).toString();
        safeSetState(() {});
      } else {
        return;
      }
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

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).bGGradientTop,
            FlutterFlowTheme.of(context).bGGradientBottom
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(0.0, -1.0),
          end: AlignmentDirectional(0, 1.0),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 0.0),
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
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(5.0, 0.0, 5.0, 0.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 25.0, 0.0, 0.0),
                    child: whitelableapp_components_library_zjscap_util
                        .wrapWithModel(
                      model: _model.weekviewDatePickerModel,
                      updateCallback: () => safeSetState(() {}),
                      child: whitelableapp_components_library_zjscap
                          .WeekviewDatePickerWidget(
                        selectedDate: _model.selectedDate,
                        weekDaysFontColor:
                            FlutterFlowTheme.of(context).textPrimary,
                        weekDaysFontSize: 12.0,
                        weekDatesFontSize: 14.0,
                        weekDatesFontColor:
                            FlutterFlowTheme.of(context).textPrimary,
                        selectedDateHighlightColor:
                            FlutterFlowTheme.of(context).weekItemSelected,
                        dates: _model.datesList,
                        onDateSelected: (dateSelected) async {
                          var _shouldSetState = false;
                          _model.selectedDate = dateSelected;
                          safeSetState(() {});
                          await Future.wait([
                            Future(() async {
                              _model.foodDiaryListPerDateResult =
                                  await FoodDiaryGroup.listFoodDiaryPerDateCall
                                      .call(
                                date: functions.getCurrentDateYYYYMMDD(
                                    _model.selectedDate),
                              );

                              _shouldSetState = true;
                              FFAppState().FoodDiaryListPerDate =
                                  FoodDiaryGroup.listFoodDiaryPerDateCall
                                      .foodDiaryList(
                                        (_model.foodDiaryListPerDateResult
                                                ?.jsonBody ??
                                            ''),
                                      )!
                                      .toList()
                                      .cast<dynamic>();
                              safeSetState(() {});
                            }),
                            Future(() async {
                              _model.foodMealTimeListResult =
                                  await FoodDiaryGroup.getFoodDiaryChronoCall
                                      .call();

                              _shouldSetState = true;
                              _model.breakfastTime = (String input) {
                                return input.contains(":")
                                    ? input
                                    : input + ":00";
                              }(getJsonField(
                                (_model.foodMealTimeListResult?.jsonBody ?? ''),
                                r'''$.Breakfast.from''',
                              ).toString());
                              _model.morningSnackTime = (String input) {
                                return input.contains(":")
                                    ? input
                                    : input + ":00";
                              }(getJsonField(
                                (_model.foodMealTimeListResult?.jsonBody ?? ''),
                                r'''$["Morning Snack"].from''',
                              ).toString());
                              _model.lunchTime = (String input) {
                                return input.contains(":")
                                    ? input
                                    : input + ":00";
                              }(getJsonField(
                                (_model.foodMealTimeListResult?.jsonBody ?? ''),
                                r'''$.Lunch.from''',
                              ).toString());
                              _model.afternoonSnackTime = (String input) {
                                return input.contains(":")
                                    ? input
                                    : input + ":00";
                              }(getJsonField(
                                (_model.foodMealTimeListResult?.jsonBody ?? ''),
                                r'''$["Afternoon Snack"].from''',
                              ).toString());
                              _model.dinnerTime = (String input) {
                                return input.contains(":")
                                    ? input
                                    : input + ":00";
                              }(getJsonField(
                                (_model.foodMealTimeListResult?.jsonBody ?? ''),
                                r'''$.Dinner.from''',
                              ).toString());
                              safeSetState(() {});
                            }),
                          ]);
                          _model.getWaterIntakeResult = await FoodDiaryGroup
                              .getWaterIntakePerDateCall
                              .call(
                            date: functions
                                .getCurrentDateYYYYMMDD(_model.selectedDate),
                          );

                          _shouldSetState = true;
                          await Future.wait([
                            Future(() async {
                              _model.diaryGoalsList = await FoodDiaryGroup
                                  .getUserDiaryGoalsCall
                                  .call();

                              _shouldSetState = true;
                              _model.foodGoal = getJsonField(
                                (_model.diaryGoalsList?.jsonBody ?? ''),
                                r'''$''',
                              );
                              safeSetState(() {});
                            }),
                          ]);
                          if ((_model.getWaterIntakeResult?.succeeded ??
                              true)) {
                            _model.currentWaterIntakePerDate = getJsonField(
                              (_model.getWaterIntakeResult?.jsonBody ?? ''),
                              r'''$.mls''',
                            ).toString();
                            safeSetState(() {});
                          } else {
                            if (_shouldSetState) safeSetState(() {});
                            return;
                          }

                          if (_shouldSetState) safeSetState(() {});
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 0.0),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      FlutterFlowTheme.of(context).bgGradientframeTop100,
                      FlutterFlowTheme.of(context).bgGradientframeBottom100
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
                    color: FlutterFlowTheme.of(context).strokeCardPrimary,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: ListView(
                    padding: EdgeInsets.zero,
                    scrollDirection: Axis.vertical,
                    children: [
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 5.0, 0.0, 0.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 8.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Today',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'SF Pro Display',
                                          color: FlutterFlowTheme.of(context)
                                              .textPrimary,
                                          fontSize: 20.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ].divide(SizedBox(height: 24.0)),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
                        child: Container(
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 16.0,
                                color: FlutterFlowTheme.of(context).dropShadowM,
                                offset: Offset(
                                  4.0,
                                  4.0,
                                ),
                              )
                            ],
                            gradient: LinearGradient(
                              colors: [
                                FlutterFlowTheme.of(context).bGCardPrimary1,
                                FlutterFlowTheme.of(context).bGCardPrimary2
                              ],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(-1.0, 0.0),
                              end: AlignmentDirectional(1.0, 0),
                            ),
                            borderRadius: BorderRadius.circular(16.0),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 16.0, 16.0, 16.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              Text(
                                                valueOrDefault<String>(
                                                  widget.calories,
                                                  '200',
                                                ),
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .headlineLarge
                                                        .override(
                                                          fontFamily:
                                                              'SF Pro Display',
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .textPrimary,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                        ),
                                              ),
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 4.0),
                                                child: Text(
                                                  'kcal',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 8.0)),
                                          ),
                                          Text(
                                            'burned during exercise',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily: 'SF Pro Display',
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .textSecondary,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.normal,
                                                ),
                                          ),
                                        ],
                                      ),
                                      Opacity(
                                        opacity: 0.6,
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 16.0, 0.0, 0.0),
                                          child: Text(
                                            'Calories',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily: 'SF Pro Display',
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.normal,
                                                ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 10.0, 0.0, 0.0),
                                        child: Container(
                                          width: double.infinity,
                                          height: 10.0,
                                          child:
                                              whitelableapp_components_library_zjscap_util
                                                  .wrapWithModel(
                                            model: _model
                                                .horizontalTooltipLegendStatsModel1,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: whitelableapp_components_library_zjscap
                                                .HorizontalTooltipLegendStatsWidget(
                                              type: 'Calories',
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 10.0, 0.0, 0.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              '0',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        fontSize: 16.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                            ),
                                            RichText(
                                              textScaler: MediaQuery.of(context)
                                                  .textScaler,
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: '1424 ',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'SF Pro Display',
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .textPrimary,
                                                          fontSize: 16.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                  ),
                                                  TextSpan(
                                                    text: '/ 2,500',
                                                    style: TextStyle(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .textSecondary,
                                                      fontSize: 12.0,
                                                    ),
                                                  )
                                                ],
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
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 12.0, 0.0, 0.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Fats',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .textSecondary,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                                ),
                                                Container(
                                                  width: 70.0,
                                                  child:
                                                      whitelableapp_components_library_zjscap_util
                                                          .wrapWithModel(
                                                    model: _model
                                                        .horizontalTooltipLegendStatsModel2,
                                                    updateCallback: () =>
                                                        safeSetState(() {}),
                                                    child: whitelableapp_components_library_zjscap
                                                        .HorizontalTooltipLegendStatsWidget(
                                                      type: 'Fats',
                                                    ),
                                                  ),
                                                ),
                                                RichText(
                                                  textScaler:
                                                      MediaQuery.of(context)
                                                          .textScaler,
                                                  text: TextSpan(
                                                    children: [
                                                      TextSpan(
                                                        text: '39',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily:
                                                                      'SF Pro Display',
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .textPrimary,
                                                                  fontSize:
                                                                      16.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                ),
                                                      ),
                                                      TextSpan(
                                                        text: ' / ',
                                                        style: TextStyle(
                                                          fontFamily:
                                                              'SF Pro Display',
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .textSecondary,
                                                          fontSize: 12.0,
                                                        ),
                                                      ),
                                                      TextSpan(
                                                        text: '82',
                                                        style: TextStyle(
                                                          fontFamily:
                                                              'SF Pro Display',
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .textSecondary,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontSize: 12.0,
                                                        ),
                                                      ),
                                                      TextSpan(
                                                        text: ' g',
                                                        style: TextStyle(
                                                          fontFamily:
                                                              'SF Pro Display',
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .textSecondary,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontSize: 12.0,
                                                        ),
                                                      )
                                                    ],
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'SF Pro Display',
                                                          letterSpacing: 0.0,
                                                        ),
                                                  ),
                                                ),
                                              ].divide(SizedBox(height: 7.0)),
                                            ),
                                            SizedBox(
                                              height: 60.0,
                                              child: VerticalDivider(
                                                thickness: 2.0,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .gray200,
                                              ),
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Carbs',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .textSecondary,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                                ),
                                                Container(
                                                  width: 70.0,
                                                  decoration: BoxDecoration(),
                                                  child:
                                                      whitelableapp_components_library_zjscap_util
                                                          .wrapWithModel(
                                                    model: _model
                                                        .horizontalTooltipLegendStatsModel3,
                                                    updateCallback: () =>
                                                        safeSetState(() {}),
                                                    child: whitelableapp_components_library_zjscap
                                                        .HorizontalTooltipLegendStatsWidget(
                                                      type: 'Carbs',
                                                    ),
                                                  ),
                                                ),
                                                RichText(
                                                  textScaler:
                                                      MediaQuery.of(context)
                                                          .textScaler,
                                                  text: TextSpan(
                                                    children: [
                                                      TextSpan(
                                                        text: '39',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily:
                                                                      'SF Pro Display',
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .textPrimary,
                                                                  fontSize:
                                                                      16.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                ),
                                                      ),
                                                      TextSpan(
                                                        text: ' / ',
                                                        style: TextStyle(
                                                          fontFamily:
                                                              'SF Pro Display',
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .textSecondary,
                                                          fontSize: 12.0,
                                                        ),
                                                      ),
                                                      TextSpan(
                                                        text: '82',
                                                        style: TextStyle(
                                                          fontFamily:
                                                              'SF Pro Display',
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .textSecondary,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontSize: 12.0,
                                                        ),
                                                      ),
                                                      TextSpan(
                                                        text: ' g',
                                                        style: TextStyle(
                                                          fontFamily:
                                                              'SF Pro Display',
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .textSecondary,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontSize: 12.0,
                                                        ),
                                                      )
                                                    ],
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'SF Pro Display',
                                                          letterSpacing: 0.0,
                                                        ),
                                                  ),
                                                ),
                                              ].divide(SizedBox(height: 7.0)),
                                            ),
                                            SizedBox(
                                              height: 60.0,
                                              child: VerticalDivider(
                                                thickness: 2.0,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .gray200,
                                              ),
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Protein',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .textSecondary,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                                ),
                                                Container(
                                                  width: 70.0,
                                                  decoration: BoxDecoration(),
                                                  child:
                                                      whitelableapp_components_library_zjscap_util
                                                          .wrapWithModel(
                                                    model: _model
                                                        .horizontalTooltipLegendStatsModel4,
                                                    updateCallback: () =>
                                                        safeSetState(() {}),
                                                    child: whitelableapp_components_library_zjscap
                                                        .HorizontalTooltipLegendStatsWidget(
                                                      type: 'Protein',
                                                    ),
                                                  ),
                                                ),
                                                RichText(
                                                  textScaler:
                                                      MediaQuery.of(context)
                                                          .textScaler,
                                                  text: TextSpan(
                                                    children: [
                                                      TextSpan(
                                                        text: '39',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  fontFamily:
                                                                      'SF Pro Display',
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .textPrimary,
                                                                  fontSize:
                                                                      16.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                ),
                                                      ),
                                                      TextSpan(
                                                        text: ' / ',
                                                        style: TextStyle(
                                                          fontFamily:
                                                              'SF Pro Display',
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .textSecondary,
                                                          fontSize: 12.0,
                                                        ),
                                                      ),
                                                      TextSpan(
                                                        text: '82',
                                                        style: TextStyle(
                                                          fontFamily:
                                                              'SF Pro Display',
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .textSecondary,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontSize: 12.0,
                                                        ),
                                                      ),
                                                      TextSpan(
                                                        text: ' g',
                                                        style: TextStyle(
                                                          fontFamily:
                                                              'SF Pro Display',
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .textSecondary,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontSize: 12.0,
                                                        ),
                                                      )
                                                    ],
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'SF Pro Display',
                                                          letterSpacing: 0.0,
                                                        ),
                                                  ),
                                                ),
                                              ].divide(SizedBox(height: 7.0)),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            0.0, 20.0, 0.0, 20.0),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                FlutterFlowTheme.of(context)
                                    .bgGradientframeTop100,
                                FlutterFlowTheme.of(context).grayBlack
                              ],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(0.0, -1.0),
                              end: AlignmentDirectional(0, 1.0),
                            ),
                            borderRadius: BorderRadius.circular(16.0),
                          ),
                          child: Stack(
                            children: [
                              wrapWithModel(
                                model: _model.waterDiaryHeaderModel,
                                updateCallback: () => safeSetState(() {}),
                                child: WaterDiaryHeaderWidget(
                                  leftIcon: Icon(
                                    Icons.water_drop_outlined,
                                    color: FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                    size: 12.0,
                                  ),
                                  title: 'Water',
                                  rightText: valueOrDefault<String>(
                                    '${valueOrDefault<String>(
                                      _model.currentWaterIntakePerDate,
                                      '0',
                                    )} ml of ${getJsonField(
                                      _model.foodGoal,
                                      r'''$.WATER.recommended''',
                                    ).toString()} ${getJsonField(
                                      _model.foodGoal,
                                      r'''$.WATER.unit''',
                                    ).toString()}',
                                    '0ml of 0ml',
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 50.0, 0.0, 0.0),
                                child: Container(
                                  height: 365.0,
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                        blurRadius: 16.0,
                                        color: FlutterFlowTheme.of(context)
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
                                        FlutterFlowTheme.of(context)
                                            .bgGradientframeTop100,
                                        FlutterFlowTheme.of(context).grayBlack
                                      ],
                                      stops: [0.0, 1.0],
                                      begin: AlignmentDirectional(0.0, -1.0),
                                      end: AlignmentDirectional(0, 1.0),
                                    ),
                                    borderRadius: BorderRadius.only(
                                      bottomLeft: Radius.circular(12.0),
                                      bottomRight: Radius.circular(12.0),
                                    ),
                                  ),
                                  child:
                                      whitelableapp_components_library_zjscap_util
                                          .wrapWithModel(
                                    model: _model.subcardXlWaterSettingsModel,
                                    updateCallback: () => safeSetState(() {}),
                                    child:
                                        whitelableapp_components_library_zjscap
                                            .SubcardXlWaterSettingsWidget(
                                      currentAmount: valueOrDefault<String>(
                                        '${valueOrDefault<String>(
                                          _model.currentWaterIntakePerDate,
                                          '0',
                                        )} ml',
                                        '0 ml',
                                      ),
                                      totalAmount: valueOrDefault<String>(
                                        'of ${valueOrDefault<String>(
                                          getJsonField(
                                            _model.foodGoal,
                                            r'''$.WATER.recommended''',
                                          )?.toString(),
                                          '0',
                                        )} ${valueOrDefault<String>(
                                          getJsonField(
                                            _model.foodGoal,
                                            r'''$.WATER.unit''',
                                          )?.toString(),
                                          'ml',
                                        )}',
                                        'of 0 ml',
                                      ),
                                      waterSettingsAction: () async {
                                        await showModalBottomSheet(
                                          isScrollControlled: true,
                                          backgroundColor: Colors.transparent,
                                          enableDrag: false,
                                          context: context,
                                          builder: (context) {
                                            return Padding(
                                              padding: MediaQuery.viewInsetsOf(
                                                  context),
                                              child:
                                                  SingleSliderBottomsheetWidget(
                                                containerLabel:
                                                    'Water Settings',
                                                buttonLabel: ' Done',
                                                containerRadius: 16.0,
                                                containerInnerPadding: 16.0,
                                                labelFontSize: 20.0,
                                                buttonWidth: 70.0,
                                                buttonHeight: 30.0,
                                                title: 'Daily Goal',
                                                subtitle: '',
                                                rightTitle: '3000 ml',
                                                initialValue: 1000.0,
                                                maxValue: 3000.0,
                                                isSubtitleVisible: true,
                                                onTapSaveAction: () async {
                                                  Navigator.pop(context);
                                                },
                                                onChanged: () async {},
                                              ),
                                            );
                                          },
                                        ).then((value) => safeSetState(() {}));
                                      },
                                      addWaterAction: () async {
                                        await showModalBottomSheet(
                                          isScrollControlled: true,
                                          backgroundColor: Colors.transparent,
                                          enableDrag: false,
                                          context: context,
                                          builder: (context) {
                                            return Padding(
                                              padding: MediaQuery.viewInsetsOf(
                                                  context),
                                              child: whitelableapp_components_library_zjscap
                                                  .SingleListCustomFilterWidget(
                                                filterName: 'Add Water',
                                                primaryButtonName:
                                                    'Add to Diary',
                                                primaryButtonIsDisabled: false,
                                                showPrimaryButton: false,
                                                secondaryButtonName: 'Test',
                                                secondaryButtonIsDisabled: true,
                                                buttonWidth: 105.0,
                                                buttonHeight: 36.0,
                                                buttonFontSize: 4.0,
                                                filterData:
                                                    FFAppState().waterData,
                                                showSecondaryButton: false,
                                                primaryButtonAction: () async {
                                                  Navigator.pop(context);
                                                },
                                                secondaryButtonAction:
                                                    () async {
                                                  Navigator.pop(context);
                                                },
                                                onToggledOn: () async {},
                                                onToggledOff: () async {},
                                              ),
                                            );
                                          },
                                        ).then((value) => safeSetState(() {}));
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (getJsonField(
                            FFAppState()
                                .FoodDiaryListPerDate
                                .elementAtOrNull(0),
                            r'''$.mealtype.recipe_courses''',
                          ) ==
                          null)
                        wrapWithModel(
                          model: _model.breakfastEmptyListModel,
                          updateCallback: () => safeSetState(() {}),
                          child: DiarySubcontentHeaderWidget(
                            leftIcon: Icon(
                              Icons.sunny_snowing,
                              color: FlutterFlowTheme.of(context).iconSecondary,
                              size: 12.0,
                            ),
                            title: 'Breakfast',
                            subtitle: '${_model.breakfastTime} AM',
                            rightText: '',
                            rightIcon: null,
                            buttonAction: () async {
                              context.pushNamed(
                                  FoodDiarySelectFoodWidget.routeName);
                            },
                            editIconAction: () async {},
                          ),
                        ),
                      if (getJsonField(
                            FFAppState()
                                .FoodDiaryListPerDate
                                .elementAtOrNull(0),
                            r'''$.mealtype.recipe_courses''',
                          ) !=
                          null)
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 20.0, 0.0, 0.0),
                          child: wrapWithModel(
                            model: _model.breakfastListModel,
                            updateCallback: () => safeSetState(() {}),
                            child: DiarySubcontentFoodListWidget(
                              leftIcon: Icon(
                                Icons.sunny_snowing,
                                color:
                                    FlutterFlowTheme.of(context).iconSecondary,
                                size: 12.0,
                              ),
                              title: 'Breakfast',
                              subtitle: '${_model.breakfastTime} AM',
                              rightText: '420 kcal',
                              date: functions
                                  .getCurrentDateYYYYMMDD(_model.selectedDate),
                              foodIdList: functions
                                  .convertListDynamicToListString(getJsonField(
                                FFAppState()
                                    .FoodDiaryListPerDate
                                    .elementAtOrNull(0),
                                r'''$.mealtype.recipe_courses''',
                                true,
                              )!),
                              isEditIconVisible: true,
                              buttonAction: () async {},
                              editIconAction: () async {
                                await showModalBottomSheet(
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
                                  enableDrag: false,
                                  context: context,
                                  builder: (context) {
                                    return Padding(
                                      padding: MediaQuery.viewInsetsOf(context),
                                      child: Container(
                                        height: 375.0,
                                        child: TimePickerWidget(
                                          onTimePicked: () async {
                                            Navigator.pop(context);
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                ).then((value) => safeSetState(() {}));
                              },
                              addFoodAction: () async {
                                await widget.addFoodAction?.call(
                                  3753,
                                  '1000',
                                  '',
                                  '',
                                  '5',
                                  '10',
                                  '3',
                                  false,
                                );
                              },
                            ),
                          ),
                        ),
                      if (_model.isMidBreakfastLunchSnackEnabled != true)
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 20.0, 0.0, 0.0),
                          child: whitelableapp_components_library_zjscap_util
                              .wrapWithModel(
                            model: _model.addMorningSnackButtonModel,
                            updateCallback: () => safeSetState(() {}),
                            child: whitelableapp_components_library_zjscap
                                .TertiaryButtonWithIconWidget(
                              buttonWidth:
                                  MediaQuery.sizeOf(context).width * 0.85,
                              buttonHeight: 36.0,
                              buttonName: 'Add Snack Here',
                              isDisabled: false,
                              buttonFontSize: 16,
                              icon: Icon(
                                Icons.add,
                                color: FlutterFlowTheme.of(context).iconPrimary,
                                size: 16.0,
                              ),
                              borderColor: FlutterFlowTheme.of(context)
                                  .strokeButtonSecondary,
                              textColor:
                                  FlutterFlowTheme.of(context).textPrimary,
                              onTap: () async {
                                _model.isMidBreakfastLunchSnackEnabled = true;
                                safeSetState(() {});
                              },
                            ),
                          ),
                        ),
                      if (_model.isMidBreakfastLunchSnackEnabled)
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 20.0, 0.0, 0.0),
                          child: wrapWithModel(
                            model: _model.morningSnackEmptyListModel,
                            updateCallback: () => safeSetState(() {}),
                            child: DiarySubcontentHeaderWidget(
                              leftIcon: Icon(
                                Icons.cookie_rounded,
                                color:
                                    FlutterFlowTheme.of(context).iconSecondary,
                                size: 12.0,
                              ),
                              title: 'Snack',
                              subtitle: '${_model.morningSnackTime} AM',
                              rightText: '',
                              buttonAction: () async {
                                await widget.addFromEmptyListAction?.call();
                              },
                              editIconAction: () async {
                                await showModalBottomSheet(
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
                                  enableDrag: false,
                                  context: context,
                                  builder: (context) {
                                    return Padding(
                                      padding: MediaQuery.viewInsetsOf(context),
                                      child: Container(
                                        height: 300.0,
                                        child: TimePickerWidget(
                                          onTimePicked: () async {
                                            Navigator.pop(context);
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                ).then((value) => safeSetState(() {}));
                              },
                            ),
                          ),
                        ),
                      if (false)
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 20.0, 0.0, 0.0),
                          child: wrapWithModel(
                            model: _model.morningSnackListModel,
                            updateCallback: () => safeSetState(() {}),
                            child: DiarySubcontentFoodListWidget(
                              leftIcon: Icon(
                                Icons.cookie_rounded,
                                color:
                                    FlutterFlowTheme.of(context).iconSecondary,
                                size: 12.0,
                              ),
                              title: 'Morning Snack',
                              subtitle: '${_model.morningSnackTime} AM',
                              rightText: '420 kcal',
                              date: functions
                                  .getCurrentDateYYYYMMDD(_model.selectedDate),
                              foodIdList: (getJsonField(
                                (_model.foodDiaryListPerDateResult?.jsonBody ??
                                    ''),
                                r'''$[1].mealtype.recipe_courses''',
                                true,
                              ) as List?)!
                                  .map<String>((e) => e.toString())
                                  .toList()
                                  .cast<String>(),
                              isEditIconVisible: false,
                              buttonAction: () async {},
                              editIconAction: () async {},
                              addFoodAction: () async {
                                await widget.addFoodAction?.call(
                                  3753,
                                  '1000',
                                  '',
                                  '',
                                  '5',
                                  '10',
                                  '3',
                                  false,
                                );
                              },
                            ),
                          ),
                        ),
                      if (valueOrDefault<bool>(
                        getJsonField(
                              FFAppState()
                                  .FoodDiaryListPerDate
                                  .elementAtOrNull(2),
                              r'''$.mealtype.recipe_courses''',
                            ) ==
                            null,
                        false,
                      ))
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 20.0, 0.0, 0.0),
                          child: wrapWithModel(
                            model: _model.lunchEmptyListModel,
                            updateCallback: () => safeSetState(() {}),
                            child: DiarySubcontentHeaderWidget(
                              leftIcon: Icon(
                                Icons.wb_sunny_outlined,
                                color:
                                    FlutterFlowTheme.of(context).iconSecondary,
                                size: 12.0,
                              ),
                              title: 'Lunch',
                              subtitle: '${_model.lunchTime} PM',
                              rightText: '',
                              buttonAction: () async {
                                await widget.addFromEmptyListAction?.call();
                              },
                              editIconAction: () async {},
                            ),
                          ),
                        ),
                      if (valueOrDefault<bool>(
                        getJsonField(
                              FFAppState()
                                  .FoodDiaryListPerDate
                                  .elementAtOrNull(0),
                              r'''$.mealtype.recipe_courses''',
                            ) !=
                            null,
                        false,
                      ))
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 20.0, 0.0, 0.0),
                          child: wrapWithModel(
                            model: _model.lunchListModel,
                            updateCallback: () => safeSetState(() {}),
                            child: DiarySubcontentFoodListWidget(
                              leftIcon: Icon(
                                Icons.wb_sunny_outlined,
                                color:
                                    FlutterFlowTheme.of(context).iconSecondary,
                                size: 12.0,
                              ),
                              title: 'Lunch',
                              subtitle: '${_model.lunchTime} PM',
                              rightText: '420 kcal',
                              date: functions
                                  .getCurrentDateYYYYMMDD(_model.selectedDate),
                              foodIdList: functions
                                  .convertListDynamicToListString(getJsonField(
                                FFAppState()
                                    .FoodDiaryListPerDate
                                    .elementAtOrNull(2),
                                r'''$.mealtype.recipe_courses''',
                                true,
                              )!),
                              isEditIconVisible: true,
                              buttonAction: () async {},
                              editIconAction: () async {
                                await showModalBottomSheet(
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
                                  enableDrag: false,
                                  context: context,
                                  builder: (context) {
                                    return Padding(
                                      padding: MediaQuery.viewInsetsOf(context),
                                      child: Container(
                                        height: 300.0,
                                        child: TimePickerWidget(
                                          onTimePicked: () async {
                                            Navigator.pop(context);
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                ).then((value) => safeSetState(() {}));
                              },
                              addFoodAction: () async {
                                await widget.addFoodAction?.call(
                                  3753,
                                  '1000',
                                  '',
                                  '',
                                  '5',
                                  '10',
                                  '3',
                                  false,
                                );
                              },
                            ),
                          ),
                        ),
                      if (!_model.isMidLunchDinnerSnackEnabled)
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 20.0, 0.0, 0.0),
                          child: whitelableapp_components_library_zjscap_util
                              .wrapWithModel(
                            model: _model.tertiaryButtonWithIconModel1,
                            updateCallback: () => safeSetState(() {}),
                            child: whitelableapp_components_library_zjscap
                                .TertiaryButtonWithIconWidget(
                              buttonWidth:
                                  MediaQuery.sizeOf(context).width * 0.85,
                              buttonHeight: 36.0,
                              buttonName: 'Add Snack Here',
                              isDisabled: false,
                              buttonFontSize: 16,
                              icon: Icon(
                                Icons.add,
                                color: FlutterFlowTheme.of(context).iconPrimary,
                                size: 16.0,
                              ),
                              borderColor: FlutterFlowTheme.of(context)
                                  .strokeButtonSecondary,
                              textColor:
                                  FlutterFlowTheme.of(context).textPrimary,
                              onTap: () async {
                                _model.isMidLunchDinnerSnackEnabled = true;
                                safeSetState(() {});
                              },
                            ),
                          ),
                        ),
                      if (_model.isMidLunchDinnerSnackEnabled)
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 20.0, 0.0, 0.0),
                          child: wrapWithModel(
                            model: _model.afternoonSnackEmptyListModel,
                            updateCallback: () => safeSetState(() {}),
                            child: DiarySubcontentHeaderWidget(
                              leftIcon: Icon(
                                Icons.cookie,
                                color:
                                    FlutterFlowTheme.of(context).iconSecondary,
                                size: 12.0,
                              ),
                              title: 'Snack',
                              subtitle: '${_model.afternoonSnackTime} PM',
                              rightText: '',
                              buttonAction: () async {
                                await widget.addFromEmptyListAction?.call();
                              },
                              editIconAction: () async {
                                await showModalBottomSheet(
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
                                  enableDrag: false,
                                  context: context,
                                  builder: (context) {
                                    return Padding(
                                      padding: MediaQuery.viewInsetsOf(context),
                                      child: Container(
                                        height: 300.0,
                                        child: TimePickerWidget(
                                          onTimePicked: () async {
                                            Navigator.pop(context);
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                ).then((value) => safeSetState(() {}));
                              },
                            ),
                          ),
                        ),
                      if (false)
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 20.0, 0.0, 0.0),
                          child: wrapWithModel(
                            model: _model.afternoonSnackListModel,
                            updateCallback: () => safeSetState(() {}),
                            child: DiarySubcontentFoodListWidget(
                              leftIcon: Icon(
                                Icons.cookie,
                                color:
                                    FlutterFlowTheme.of(context).iconSecondary,
                                size: 12.0,
                              ),
                              title: 'Afternoon  Snack',
                              subtitle: '${_model.afternoonSnackTime} PM',
                              rightText: '420 kcal',
                              date: functions
                                  .getCurrentDateYYYYMMDD(_model.selectedDate),
                              foodIdList: functions
                                  .convertListDynamicToListString(getJsonField(
                                FFAppState()
                                    .FoodDiaryListPerDate
                                    .elementAtOrNull(3),
                                r'''$.mealtype.recipe_courses''',
                                true,
                              )!),
                              isEditIconVisible: false,
                              buttonAction: () async {},
                              editIconAction: () async {},
                              addFoodAction: () async {
                                await widget.addFoodAction?.call(
                                  3753,
                                  '1000',
                                  '',
                                  '',
                                  '5',
                                  '10',
                                  '3',
                                  false,
                                );
                              },
                            ),
                          ),
                        ),
                      if (valueOrDefault<bool>(
                        getJsonField(
                              FFAppState()
                                  .FoodDiaryListPerDate
                                  .elementAtOrNull(4),
                              r'''$.mealtype.recipe_courses''',
                            ) ==
                            null,
                        false,
                      ))
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 20.0, 0.0, 0.0),
                          child: wrapWithModel(
                            model: _model.dinnerEmptyListModel,
                            updateCallback: () => safeSetState(() {}),
                            child: DiarySubcontentHeaderWidget(
                              leftIcon: FaIcon(
                                FontAwesomeIcons.moon,
                                color:
                                    FlutterFlowTheme.of(context).iconSecondary,
                                size: 12.0,
                              ),
                              title: 'Dinner',
                              subtitle: '${_model.dinnerTime} PM',
                              rightText: '',
                              rightIcon: null,
                              buttonAction: () async {
                                await widget.addFromEmptyListAction?.call();
                              },
                              editIconAction: () async {},
                            ),
                          ),
                        ),
                      if (valueOrDefault<bool>(
                        getJsonField(
                              FFAppState()
                                  .FoodDiaryListPerDate
                                  .elementAtOrNull(4),
                              r'''$.mealtype.recipe_courses''',
                            ) !=
                            null,
                        false,
                      ))
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 20.0, 0.0, 0.0),
                          child: wrapWithModel(
                            model: _model.dinnerListModel,
                            updateCallback: () => safeSetState(() {}),
                            child: DiarySubcontentFoodListWidget(
                              leftIcon: FaIcon(
                                FontAwesomeIcons.moon,
                                color:
                                    FlutterFlowTheme.of(context).iconSecondary,
                                size: 12.0,
                              ),
                              title: 'Dinner',
                              subtitle: '${_model.dinnerTime} PM',
                              rightText: '420 kcal',
                              date: functions
                                  .getCurrentDateYYYYMMDD(_model.selectedDate),
                              foodIdList: functions
                                  .convertListDynamicToListString(getJsonField(
                                FFAppState()
                                    .FoodDiaryListPerDate
                                    .elementAtOrNull(4),
                                r'''$.mealtype.recipe_courses''',
                                true,
                              )!),
                              isEditIconVisible: true,
                              buttonAction: () async {},
                              editIconAction: () async {
                                await showModalBottomSheet(
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
                                  enableDrag: false,
                                  context: context,
                                  builder: (context) {
                                    return Padding(
                                      padding: MediaQuery.viewInsetsOf(context),
                                      child: Container(
                                        height: 300.0,
                                        child: TimePickerWidget(
                                          onTimePicked: () async {
                                            Navigator.pop(context);
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                ).then((value) => safeSetState(() {}));
                              },
                              addFoodAction: () async {
                                await widget.addFoodAction?.call(
                                  3753,
                                  '1000',
                                  '',
                                  '',
                                  '5',
                                  '10',
                                  '3',
                                  false,
                                );
                              },
                            ),
                          ),
                        ),
                      if (false)
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 20.0, 0.0, 20.0),
                          child: whitelableapp_components_library_zjscap_util
                              .wrapWithModel(
                            model: _model.tertiaryButtonWithIconModel2,
                            updateCallback: () => safeSetState(() {}),
                            child: whitelableapp_components_library_zjscap
                                .TertiaryButtonWithIconWidget(
                              buttonWidth:
                                  MediaQuery.sizeOf(context).width * 0.85,
                              buttonHeight: 36.0,
                              buttonName: 'Add Snack Here',
                              isDisabled: false,
                              buttonFontSize: 16,
                              icon: FaIcon(
                                FontAwesomeIcons.plus,
                                color: FlutterFlowTheme.of(context).iconPrimary,
                                size: 16.0,
                              ),
                              borderColor: FlutterFlowTheme.of(context)
                                  .strokeButtonSecondary,
                              textColor:
                                  FlutterFlowTheme.of(context).textPrimary,
                              onTap: () async {
                                _model.isLateDinnerSnack = true;
                                safeSetState(() {});
                              },
                            ),
                          ),
                        ),
                      if (false)
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 20.0, 0.0, 0.0),
                          child: wrapWithModel(
                            model: _model.midnightSnackEmptyListModel,
                            updateCallback: () => safeSetState(() {}),
                            child: DiarySubcontentHeaderWidget(
                              leftIcon: Icon(
                                FFIcons.kforkKnife,
                                color:
                                    FlutterFlowTheme.of(context).iconSecondary,
                                size: 12.0,
                              ),
                              title: 'Midnight Snack',
                              subtitle: '12:00 AM',
                              rightText: '',
                              rightIcon: Icon(
                                Icons.cookie_outlined,
                                size: 16.0,
                              ),
                              buttonAction: () async {
                                await widget.addFromEmptyListAction?.call();
                              },
                              editIconAction: () async {},
                            ),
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
    );
  }
}
