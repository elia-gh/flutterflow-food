import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'slider_v2_model.dart';
export 'slider_v2_model.dart';

class SliderV2Widget extends StatefulWidget {
  const SliderV2Widget({
    super.key,
    this.containerBGColor,
    this.containerRadius,
    this.containerBorderColor,
    this.containerElevation,
    this.innerPadding,
    this.label,
    this.labeSize,
    this.value,
    this.maxPoint,
  });

  final Color? containerBGColor;
  final double? containerRadius;
  final Color? containerBorderColor;
  final double? containerElevation;
  final double? innerPadding;
  final String? label;
  final double? labeSize;
  final int? value;
  final int? maxPoint;

  @override
  State<SliderV2Widget> createState() => _SliderV2WidgetState();
}

class _SliderV2WidgetState extends State<SliderV2Widget> {
  late SliderV2Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SliderV2Model());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      elevation: valueOrDefault<double>(
        widget!.containerElevation,
        0.0,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.containerRadius,
          0.0,
        )),
      ),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: widget!.containerBGColor,
          borderRadius: BorderRadius.circular(valueOrDefault<double>(
            widget!.containerRadius,
            0.0,
          )),
          border: Border.all(
            color: valueOrDefault<Color>(
              widget!.containerBorderColor,
              Colors.transparent,
            ),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(valueOrDefault<double>(
            widget!.innerPadding,
            0.0,
          )),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget!.label != null && widget!.label != '')
                Align(
                  alignment: AlignmentDirectional(-1.0, 0.0),
                  child: Text(
                    valueOrDefault<String>(
                      widget!.label,
                      '--',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          fontSize: valueOrDefault<double>(
                            widget!.labeSize,
                            14.0,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ),
              Container(
                width: double.infinity,
                height: 50.0,
                decoration: BoxDecoration(),
                child: Container(
                  width: double.infinity,
                  child: Stack(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    children: [
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        child: Container(
                          width: double.infinity,
                          height: 12.0,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                FlutterFlowTheme.of(context).buttonPrimary1,
                                FlutterFlowTheme.of(context).buttonPrimary2
                              ],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(0.0, 1.0),
                              end: AlignmentDirectional(0, -1.0),
                            ),
                            borderRadius: BorderRadius.circular(50.0),
                          ),
                        ),
                      ),
                      Align(
                        alignment: AlignmentDirectional(
                            valueOrDefault<double>(
                              () {
                                if (_model.currentValue == 1.0) {
                                  return -1.0;
                                } else if (_model.currentValue == 2.0) {
                                  return -0.67;
                                } else if (_model.currentValue == 3.0) {
                                  return -0.33;
                                } else if (_model.currentValue == 4.0) {
                                  return 0.0;
                                } else if (_model.currentValue == 5.0) {
                                  return 0.33;
                                } else if (_model.currentValue == 6.0) {
                                  return 0.67;
                                } else {
                                  return 1.0;
                                }
                              }(),
                              0.0,
                            ),
                            0.0),
                        child: Container(
                          width: 40.0,
                          height: 40.0,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: FlutterFlowTheme.of(context).gray400,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(3.0),
                            child: Container(
                              width: double.infinity,
                              height: double.infinity,
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                boxShadow: [
                                  BoxShadow(
                                    blurRadius: 4.0,
                                    color: Color(0x33000000),
                                    offset: Offset(
                                      2.0,
                                      2.0,
                                    ),
                                  )
                                ],
                                shape: BoxShape.circle,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.arrow_back_sharp,
                                    color: FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                    size: 10.0,
                                  ),
                                  SizedBox(
                                    height: 12.0,
                                    child: VerticalDivider(
                                      width: 1.0,
                                      thickness: 1.0,
                                      color: FlutterFlowTheme.of(context)
                                          .iconSecondary,
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_forward,
                                    color: FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                    size: 10.0,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      Opacity(
                        opacity: 0.0,
                        child: Slider(
                          activeColor: Colors.transparent,
                          inactiveColor: FlutterFlowTheme.of(context).grey200,
                          min: 1.0,
                          max: valueOrDefault<double>(
                            widget!.maxPoint?.toDouble(),
                            7.0,
                          ),
                          value: _model.sliderValue ??= valueOrDefault<double>(
                            widget!.value?.toDouble(),
                            1.0,
                          ),
                          onChanged: (newValue) async {
                            newValue =
                                double.parse(newValue.toStringAsFixed(2));
                            safeSetState(() => _model.sliderValue = newValue);
                            _model.currentValue = _model.sliderValue;
                            safeSetState(() {});
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(),
                  ),
                  child: Stack(
                    children: [
                      if (_model.currentValue == 1.0)
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Text(
                              'Almost always untrue',
                              textAlign: TextAlign.start,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context)
                                        .textSecondary,
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                  ),
                            ),
                            Expanded(
                              child: Container(
                                width: double.infinity,
                                height: 12.0,
                                decoration: BoxDecoration(),
                              ),
                            ),
                          ],
                        ),
                      if (_model.currentValue == 2.0)
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(
                              child: Container(
                                width: double.infinity,
                                height: 12.0,
                                decoration: BoxDecoration(),
                              ),
                            ),
                            Text(
                              'Usually untrue',
                              textAlign: TextAlign.center,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context)
                                        .textSecondary,
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                  ),
                            ),
                            Expanded(
                              flex: 5,
                              child: Container(
                                width: double.infinity,
                                height: 12.0,
                                decoration: BoxDecoration(),
                              ),
                            ),
                          ],
                        ),
                      if (_model.currentValue == 3.0)
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(
                              flex: 2,
                              child: Container(
                                width: double.infinity,
                                height: 12.0,
                                decoration: BoxDecoration(),
                              ),
                            ),
                            Text(
                              'More often untrue than true',
                              textAlign: TextAlign.center,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context)
                                        .textSecondary,
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                  ),
                            ),
                            Expanded(
                              flex: 4,
                              child: Container(
                                width: double.infinity,
                                height: 12.0,
                                decoration: BoxDecoration(),
                              ),
                            ),
                          ],
                        ),
                      if (_model.currentValue == 4.0)
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(
                              flex: 3,
                              child: Container(
                                width: double.infinity,
                                height: 12.0,
                                decoration: BoxDecoration(),
                              ),
                            ),
                            Text(
                              'Equally often true and untrue',
                              textAlign: TextAlign.center,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context)
                                        .textSecondary,
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                  ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Container(
                                width: double.infinity,
                                height: 12.0,
                                decoration: BoxDecoration(),
                              ),
                            ),
                          ],
                        ),
                      if (_model.currentValue == 5.0)
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(
                              flex: 4,
                              child: Container(
                                width: double.infinity,
                                height: 12.0,
                                decoration: BoxDecoration(),
                              ),
                            ),
                            Text(
                              'More often true than untrue',
                              textAlign: TextAlign.center,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context)
                                        .textSecondary,
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                  ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Container(
                                width: double.infinity,
                                height: 12.0,
                                decoration: BoxDecoration(),
                              ),
                            ),
                          ],
                        ),
                      if (_model.currentValue == 6.0)
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(
                              flex: 5,
                              child: Container(
                                width: double.infinity,
                                height: 12.0,
                                decoration: BoxDecoration(),
                              ),
                            ),
                            Text(
                              'Usually true',
                              textAlign: TextAlign.center,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context)
                                        .textSecondary,
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                  ),
                            ),
                            Expanded(
                              child: Container(
                                width: double.infinity,
                                height: 12.0,
                                decoration: BoxDecoration(),
                              ),
                            ),
                          ],
                        ),
                      if (_model.currentValue == 7.0)
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(
                              flex: 5,
                              child: Container(
                                width: double.infinity,
                                height: 12.0,
                                decoration: BoxDecoration(),
                              ),
                            ),
                            Text(
                              'Almost always true',
                              textAlign: TextAlign.center,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context)
                                        .textSecondary,
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                  ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
