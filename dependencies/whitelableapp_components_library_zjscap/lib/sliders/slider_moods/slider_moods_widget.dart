import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'slider_moods_model.dart';
export 'slider_moods_model.dart';

class SliderMoodsWidget extends StatefulWidget {
  const SliderMoodsWidget({
    super.key,
    this.containerBGColor,
    this.containerRadius,
    this.containerBorderColor,
    this.containerElevation,
    this.innerPadding,
    this.label,
    this.labelSize,
    this.value,
    this.items,
    this.onSlideAction,
  });

  final Color? containerBGColor;
  final double? containerRadius;
  final Color? containerBorderColor;
  final double? containerElevation;
  final double? innerPadding;
  final String? label;
  final double? labelSize;
  final int? value;
  final List<String>? items;
  final Future Function(String sliderValue)? onSlideAction;

  @override
  State<SliderMoodsWidget> createState() => _SliderMoodsWidgetState();
}

class _SliderMoodsWidgetState extends State<SliderMoodsWidget> {
  late SliderMoodsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SliderMoodsModel());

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
                            widget!.labelSize,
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
                                FlutterFlowTheme.of(context)
                                    .graphBlueLinearGradient0,
                                FlutterFlowTheme.of(context)
                                    .graphBlueLinearGradient100
                              ],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(0.0, -1.0),
                              end: AlignmentDirectional(0, 1.0),
                            ),
                            borderRadius: BorderRadius.circular(50.0),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        child: Container(
                          width: double.infinity,
                          height: 12.0,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                FlutterFlowTheme.of(context).graphsWhite0,
                                FlutterFlowTheme.of(context).graphsWhite100,
                                FlutterFlowTheme.of(context).graphsWhite70,
                                FlutterFlowTheme.of(context).graphsWhite0
                              ],
                              stops: [0.0, 0.1, 0.25, 1.0],
                              begin: AlignmentDirectional(0.0, -1.0),
                              end: AlignmentDirectional(0, 1.0),
                            ),
                            borderRadius: BorderRadius.circular(50.0),
                          ),
                        ),
                      ),
                      Align(
                        alignment: AlignmentDirectional(
                            valueOrDefault<double>(
                              ((_model.currentValue - 1) /
                                          (valueOrDefault<int>(
                                                widget!.items?.length,
                                                7,
                                              ) -
                                              1)) *
                                      2 -
                                  1,
                              -1.0,
                            ),
                            0.0),
                        child: Container(
                          width: 40.0,
                          height: 40.0,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color:
                                  FlutterFlowTheme.of(context).strokeSecondary,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(3.0),
                            child: Container(
                              width: double.infinity,
                              height: double.infinity,
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    blurRadius: 4.0,
                                    color: FlutterFlowTheme.of(context)
                                        .dropShadowM,
                                    offset: Offset(
                                      2.0,
                                      2.0,
                                    ),
                                  )
                                ],
                                gradient: LinearGradient(
                                  colors: [
                                    FlutterFlowTheme.of(context)
                                        .bGPopupGradientTop,
                                    FlutterFlowTheme.of(context)
                                        .bGPopupGradientBottom
                                  ],
                                  stops: [0.0, 1.0],
                                  begin: AlignmentDirectional(0.0, -1.0),
                                  end: AlignmentDirectional(0, 1.0),
                                ),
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
                        child: Align(
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Slider(
                            activeColor: Colors.transparent,
                            inactiveColor: FlutterFlowTheme.of(context)
                                .graphsEmptyState100,
                            min: 1.0,
                            max: valueOrDefault<double>(
                              widget!.items?.length?.toDouble(),
                              7.0,
                            ),
                            value: _model.sliderValue ??= 1.0,
                            onChanged: (newValue) async {
                              newValue =
                                  double.parse(newValue.toStringAsFixed(2));
                              safeSetState(() => _model.sliderValue = newValue);
                              _model.currentValue = _model.sliderValue!;
                              safeSetState(() {});
                              await widget.onSlideAction?.call(
                                (widget!.items!.elementAtOrNull(
                                    (_model.currentValue - 1).toInt()))!,
                              );
                            },
                          ),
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
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        valueOrDefault<String>(
                          widget!.items?.elementAtOrNull(valueOrDefault<int>(
                            valueOrDefault<double>(
                                  _model.currentValue,
                                  1.0,
                                ).toInt() -
                                1,
                            0,
                          )),
                          'Usually Untrue',
                        ),
                        textAlign: TextAlign.start,
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: FlutterFlowTheme.of(context).textSecondary,
                              fontSize: 12.0,
                              letterSpacing: 0.0,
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
    );
  }
}
