import '/buttons/icon_button/icon_button_widget.dart';
import '/cards/fitness/strength_workout_list_card/strength_workout_list_card_widget.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:math';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'strength_list_with_popup_model.dart';
export 'strength_list_with_popup_model.dart';

class StrengthListWithPopupWidget extends StatefulWidget {
  const StrengthListWithPopupWidget({
    super.key,
    this.percentageValue,
    this.status,
    this.label,
    this.reps,
    this.rest,
    this.imageUrl,
    this.sets,
    this.weight,
  });

  final double? percentageValue;
  final String? status;
  final String? label;
  final int? reps;
  final int? rest;
  final String? imageUrl;
  final int? sets;
  final int? weight;

  @override
  State<StrengthListWithPopupWidget> createState() =>
      _StrengthListWithPopupWidgetState();
}

class _StrengthListWithPopupWidgetState
    extends State<StrengthListWithPopupWidget> with TickerProviderStateMixin {
  late StrengthListWithPopupModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StrengthListWithPopupModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.work = widget!.reps!;
      _model.rest = widget!.rest!;
      _model.sets = widget!.sets!;
      _model.weight = widget!.weight!;
      safeSetState(() {});
    });

    animationsMap.addAll({
      'stackOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: Offset(0.0, -100.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
    });
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          wrapWithModel(
            model: _model.strengthWorkoutListCardModel,
            updateCallback: () => safeSetState(() {}),
            child: StrengthWorkoutListCardWidget(
              percentageValue: widget!.percentageValue,
              status: widget!.status,
              label: widget!.label,
              reps: widget!.reps,
              rest: widget!.rest,
              imageUrl: widget!.imageUrl,
              sets: widget!.sets,
              weight: widget!.weight,
              moreOnTapAction: () async {},
              favOnTapAction: () async {},
              cardOnTapAction: () async {
                _model.showPopUp = !_model.showPopUp;
                safeSetState(() {});
              },
            ),
          ),
          if (_model.showPopUp == true)
            ClipRRect(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 4.0, 0.0, 0.0),
                  child: Stack(
                    alignment: AlignmentDirectional(0.0, 1.0),
                    children: [
                      Container(
                        width: double.infinity,
                        height: 54.0,
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).subcard,
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(12.0),
                            bottomRight: Radius.circular(12.0),
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 22.0, 0.0, 12.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.check_circle_outlined,
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      size: 12.0,
                                    ),
                                    Text(
                                      'Apply All',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SF Pro Display',
                                            package:
                                                'whitelableapp_components_library_zjscap',
                                            fontSize: 12.0,
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                  ].divide(SizedBox(width: 8.0)),
                                ),
                              ),
                              SizedBox(
                                height: 100.0,
                                child: VerticalDivider(
                                  width: 1.0,
                                  thickness: 1.0,
                                  color: FlutterFlowTheme.of(context)
                                      .strokeSecondary,
                                ),
                              ),
                              SizedBox(
                                height: 100.0,
                                child: VerticalDivider(
                                  width: 1.0,
                                  thickness: 1.0,
                                  color:
                                      FlutterFlowTheme.of(context).dropShadowS2,
                                ),
                              ),
                              Expanded(
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.restart_alt_sharp,
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      size: 12.0,
                                    ),
                                    Text(
                                      'Reset',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SF Pro Display',
                                            package:
                                                'whitelableapp_components_library_zjscap',
                                            fontSize: 12.0,
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                  ].divide(SizedBox(width: 8.0)),
                                ),
                              ),
                              SizedBox(
                                height: 100.0,
                                child: VerticalDivider(
                                  width: 1.0,
                                  thickness: 1.0,
                                  color: FlutterFlowTheme.of(context)
                                      .strokeSecondary,
                                ),
                              ),
                              SizedBox(
                                height: 100.0,
                                child: VerticalDivider(
                                  width: 1.0,
                                  thickness: 1.0,
                                  color:
                                      FlutterFlowTheme.of(context).dropShadowS2,
                                ),
                              ),
                              Expanded(
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.swap_horiz,
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      size: 12.0,
                                    ),
                                    Text(
                                      'Change',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SF Pro Display',
                                            package:
                                                'whitelableapp_components_library_zjscap',
                                            fontSize: 12.0,
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                  ].divide(SizedBox(width: 8.0)),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 44.0),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 4.0,
                                color: FlutterFlowTheme.of(context).dropShadowM,
                                offset: Offset(
                                  2.0,
                                  2.0,
                                ),
                              )
                            ],
                            gradient: LinearGradient(
                              colors: [
                                FlutterFlowTheme.of(context).cardGradient1,
                                FlutterFlowTheme.of(context).cardGradient2
                              ],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(-1.0, -0.87),
                              end: AlignmentDirectional(1.0, 0.87),
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(
                              color: FlutterFlowTheme.of(context).strokePrimary,
                              width: 2.0,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 4.0, 16.0, 4.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 16.0, 0.0, 16.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      wrapWithModel(
                                        model: _model.iconButtonModel1,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: IconButtonWidget(
                                          buttonDiameter: 44.0,
                                          borderColor:
                                              FlutterFlowTheme.of(context)
                                                  .iconButtonOutline,
                                          innerPadding: 4.0,
                                          buttonColor:
                                              FlutterFlowTheme.of(context)
                                                  .iconButtonBG,
                                          isGradient: false,
                                          buttonIcon: FaIcon(
                                            FontAwesomeIcons.minus,
                                            color: FlutterFlowTheme.of(context)
                                                .iconSecondary,
                                            size: 16.0,
                                          ),
                                          isDisabled: false,
                                          onTapAction: () async {
                                            if (_model.sets > 1) {
                                              _model.sets = _model.sets + -1;
                                              safeSetState(() {});
                                            }
                                          },
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Text(
                                              'SETS',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        package:
                                                            'whitelableapp_components_library_zjscap',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .textSecondary,
                                                        fontSize: 12.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                            ),
                                            Text(
                                              valueOrDefault<String>(
                                                _model.sets.toString(),
                                                '0',
                                              ),
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        package:
                                                            'whitelableapp_components_library_zjscap',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .textPrimary,
                                                        fontSize: 32.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      wrapWithModel(
                                        model: _model.iconButtonModel2,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: IconButtonWidget(
                                          buttonDiameter: 44.0,
                                          borderColor:
                                              FlutterFlowTheme.of(context)
                                                  .iconButtonOutline,
                                          innerPadding: 4.0,
                                          buttonColor:
                                              FlutterFlowTheme.of(context)
                                                  .iconButtonBG,
                                          isGradient: false,
                                          buttonIcon: FaIcon(
                                            FontAwesomeIcons.plus,
                                            color: FlutterFlowTheme.of(context)
                                                .iconSecondary,
                                            size: 16.0,
                                          ),
                                          isDisabled: false,
                                          onTapAction: () async {
                                            _model.sets = _model.sets + 1;
                                            safeSetState(() {});
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Divider(
                                  height: 1.0,
                                  thickness: 1.0,
                                  color: FlutterFlowTheme.of(context)
                                      .strokeSecondary,
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 16.0, 0.0, 16.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      wrapWithModel(
                                        model: _model.iconButtonModel3,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: IconButtonWidget(
                                          buttonDiameter: 44.0,
                                          borderColor:
                                              FlutterFlowTheme.of(context)
                                                  .iconButtonOutline,
                                          innerPadding: 4.0,
                                          buttonColor:
                                              FlutterFlowTheme.of(context)
                                                  .iconButtonBG,
                                          isGradient: false,
                                          buttonIcon: FaIcon(
                                            FontAwesomeIcons.minus,
                                            color: FlutterFlowTheme.of(context)
                                                .iconSecondary,
                                            size: 16.0,
                                          ),
                                          isDisabled: false,
                                          onTapAction: () async {
                                            if (_model.work > 1) {
                                              _model.work = _model.work + -1;
                                              safeSetState(() {});
                                            }
                                          },
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Text(
                                              'REPS',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        package:
                                                            'whitelableapp_components_library_zjscap',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .textSecondary,
                                                        fontSize: 12.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                            ),
                                            Text(
                                              valueOrDefault<String>(
                                                _model.work.toString(),
                                                '0',
                                              ),
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        package:
                                                            'whitelableapp_components_library_zjscap',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .textPrimary,
                                                        fontSize: 32.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      wrapWithModel(
                                        model: _model.iconButtonModel4,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: IconButtonWidget(
                                          buttonDiameter: 44.0,
                                          borderColor:
                                              FlutterFlowTheme.of(context)
                                                  .iconButtonOutline,
                                          innerPadding: 4.0,
                                          buttonColor:
                                              FlutterFlowTheme.of(context)
                                                  .iconButtonBG,
                                          isGradient: false,
                                          buttonIcon: FaIcon(
                                            FontAwesomeIcons.plus,
                                            color: FlutterFlowTheme.of(context)
                                                .iconSecondary,
                                            size: 16.0,
                                          ),
                                          isDisabled: false,
                                          onTapAction: () async {
                                            _model.work = _model.work + 1;
                                            safeSetState(() {});
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Divider(
                                  height: 1.0,
                                  thickness: 1.0,
                                  color: FlutterFlowTheme.of(context)
                                      .strokeSecondary,
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 16.0, 0.0, 16.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      wrapWithModel(
                                        model: _model.iconButtonModel5,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: IconButtonWidget(
                                          buttonDiameter: 44.0,
                                          borderColor:
                                              FlutterFlowTheme.of(context)
                                                  .iconButtonOutline,
                                          innerPadding: 4.0,
                                          buttonColor:
                                              FlutterFlowTheme.of(context)
                                                  .iconButtonBG,
                                          isGradient: false,
                                          buttonIcon: FaIcon(
                                            FontAwesomeIcons.minus,
                                            color: FlutterFlowTheme.of(context)
                                                .iconSecondary,
                                            size: 16.0,
                                          ),
                                          isDisabled: false,
                                          onTapAction: () async {
                                            if (_model.weight > 1) {
                                              _model.weight =
                                                  _model.weight + -1;
                                              safeSetState(() {});
                                            }
                                          },
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Text(
                                              'WEIGHT',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        package:
                                                            'whitelableapp_components_library_zjscap',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .textSecondary,
                                                        fontSize: 12.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                            ),
                                            Text(
                                              '${_model.weight.toString()}kg',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        package:
                                                            'whitelableapp_components_library_zjscap',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .textPrimary,
                                                        fontSize: 32.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      wrapWithModel(
                                        model: _model.iconButtonModel6,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: IconButtonWidget(
                                          buttonDiameter: 44.0,
                                          borderColor:
                                              FlutterFlowTheme.of(context)
                                                  .iconButtonOutline,
                                          innerPadding: 4.0,
                                          buttonColor:
                                              FlutterFlowTheme.of(context)
                                                  .iconButtonBG,
                                          isGradient: false,
                                          buttonIcon: FaIcon(
                                            FontAwesomeIcons.plus,
                                            color: FlutterFlowTheme.of(context)
                                                .iconSecondary,
                                            size: 16.0,
                                          ),
                                          isDisabled: false,
                                          onTapAction: () async {
                                            _model.weight = _model.weight + 1;
                                            safeSetState(() {});
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Divider(
                                  height: 1.0,
                                  thickness: 1.0,
                                  color: FlutterFlowTheme.of(context)
                                      .strokeSecondary,
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 16.0, 0.0, 16.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      wrapWithModel(
                                        model: _model.iconButtonModel7,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: IconButtonWidget(
                                          buttonDiameter: 44.0,
                                          borderColor:
                                              FlutterFlowTheme.of(context)
                                                  .iconButtonOutline,
                                          innerPadding: 4.0,
                                          buttonColor:
                                              FlutterFlowTheme.of(context)
                                                  .iconButtonBG,
                                          isGradient: false,
                                          buttonIcon: FaIcon(
                                            FontAwesomeIcons.minus,
                                            color: FlutterFlowTheme.of(context)
                                                .iconSecondary,
                                            size: 16.0,
                                          ),
                                          isDisabled: false,
                                          onTapAction: () async {
                                            if (_model.rest > 1) {
                                              _model.rest = _model.rest + -1;
                                              safeSetState(() {});
                                            }
                                          },
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Text(
                                              'REST',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        package:
                                                            'whitelableapp_components_library_zjscap',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .textSecondary,
                                                        fontSize: 12.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                            ),
                                            Text(
                                              '${valueOrDefault<String>(
                                                _model.rest.toString(),
                                                '0',
                                              )}s',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        package:
                                                            'whitelableapp_components_library_zjscap',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .textPrimary,
                                                        fontSize: 32.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      wrapWithModel(
                                        model: _model.iconButtonModel8,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: IconButtonWidget(
                                          buttonDiameter: 44.0,
                                          borderColor:
                                              FlutterFlowTheme.of(context)
                                                  .iconButtonOutline,
                                          innerPadding: 4.0,
                                          buttonColor:
                                              FlutterFlowTheme.of(context)
                                                  .iconButtonBG,
                                          isGradient: false,
                                          buttonIcon: FaIcon(
                                            FontAwesomeIcons.plus,
                                            color: FlutterFlowTheme.of(context)
                                                .iconSecondary,
                                            size: 16.0,
                                          ),
                                          isDisabled: false,
                                          onTapAction: () async {
                                            _model.rest = _model.rest + 1;
                                            safeSetState(() {});
                                          },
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
                    ],
                  ).animateOnPageLoad(
                      animationsMap['stackOnPageLoadAnimation']!),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
