import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'emoji_slider_v2_model.dart';
export 'emoji_slider_v2_model.dart';

class EmojiSliderV2Widget extends StatefulWidget {
  const EmojiSliderV2Widget({
    super.key,
    this.containerBGColor,
    this.containerRadius,
    this.containerBorderColor,
    this.containerElevation,
    this.innerPadding,
    this.label,
    this.labeSize,
  });

  final Color? containerBGColor;
  final double? containerRadius;
  final Color? containerBorderColor;
  final double? containerElevation;
  final double? innerPadding;
  final String? label;
  final double? labeSize;

  @override
  State<EmojiSliderV2Widget> createState() => _EmojiSliderV2WidgetState();
}

class _EmojiSliderV2WidgetState extends State<EmojiSliderV2Widget> {
  late EmojiSliderV2Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EmojiSliderV2Model());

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
                Text(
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
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    () {
                      if (_model.currentValue == 1.0) {
                        return '😢';
                      } else if (_model.currentValue == 2.0) {
                        return '☹';
                      } else if (_model.currentValue == 3.0) {
                        return '😊';
                      } else if (_model.currentValue == 4.0) {
                        return '😄';
                      } else {
                        return '🥳';
                      }
                    }(),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          fontSize: 40.0,
                          letterSpacing: 0.0,
                        ),
                  ),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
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
                                            Color(0xFFF83446),
                                            Color(0xFFFC823A),
                                            Color(0xFFF6BC2F),
                                            Color(0xFFA6D467),
                                            Color(0xFF06C167)
                                          ],
                                          stops: [0.0, 0.25, 0.5, 0.75, 1.0],
                                          begin:
                                              AlignmentDirectional(-1.0, 0.0),
                                          end: AlignmentDirectional(1.0, 0),
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(50.0),
                                      ),
                                    ),
                                  ),
                                  Align(
                                    alignment: AlignmentDirectional(
                                        valueOrDefault<double>(
                                          () {
                                            if (_model.currentValue == 1.0) {
                                              return -1.0;
                                            } else if (_model.currentValue ==
                                                2.0) {
                                              return -0.5;
                                            } else if (_model.currentValue ==
                                                3.0) {
                                              return 0.0;
                                            } else if (_model.currentValue ==
                                                4.0) {
                                              return 0.5;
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
                                          color: FlutterFlowTheme.of(context)
                                              .gray400,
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
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                Icons.arrow_back_sharp,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .iconSecondary,
                                                size: 10.0,
                                              ),
                                              SizedBox(
                                                height: 12.0,
                                                child: VerticalDivider(
                                                  width: 1.0,
                                                  thickness: 1.0,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .iconSecondary,
                                                ),
                                              ),
                                              Icon(
                                                Icons.arrow_forward,
                                                color:
                                                    FlutterFlowTheme.of(context)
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
                                      inactiveColor:
                                          FlutterFlowTheme.of(context).grey200,
                                      min: 1.0,
                                      max: 5.0,
                                      value: _model.sliderValue ??= 1.0,
                                      divisions: 4,
                                      onChanged: (newValue) async {
                                        newValue = double.parse(
                                            newValue.toStringAsFixed(2));
                                        safeSetState(() =>
                                            _model.sliderValue = newValue);
                                        _model.currentValue =
                                            _model.sliderValue;
                                        safeSetState(() {});
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      'Low',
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
                                  ),
                                  Text(
                                    'High',
                                    textAlign: TextAlign.end,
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
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
