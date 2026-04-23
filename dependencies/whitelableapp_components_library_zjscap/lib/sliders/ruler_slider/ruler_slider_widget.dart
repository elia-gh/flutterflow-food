import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'ruler_slider_model.dart';
export 'ruler_slider_model.dart';

class RulerSliderWidget extends StatefulWidget {
  const RulerSliderWidget({
    super.key,
    this.containerBGColor,
    this.containerRadius,
    this.containerBorderColor,
    this.containerElevation,
    this.innerPadding,
    this.label,
    this.labeSize,
    this.callbackAction,
    this.bgGradient1,
    this.bgGradient2,
  });

  final Color? containerBGColor;
  final double? containerRadius;
  final Color? containerBorderColor;
  final double? containerElevation;
  final double? innerPadding;
  final String? label;
  final double? labeSize;
  final Future Function()? callbackAction;
  final Color? bgGradient1;
  final Color? bgGradient2;

  @override
  State<RulerSliderWidget> createState() => _RulerSliderWidgetState();
}

class _RulerSliderWidgetState extends State<RulerSliderWidget> {
  late RulerSliderModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RulerSliderModel());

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
          gradient: LinearGradient(
            colors: [
              valueOrDefault<Color>(
                widget!.bgGradient1,
                FlutterFlowTheme.of(context).bGCardPrimary1,
              ),
              valueOrDefault<Color>(
                widget!.bgGradient2,
                FlutterFlowTheme.of(context).bGCardPrimary2,
              )
            ],
            stops: [0.0, 1.0],
            begin: AlignmentDirectional(-0.64, -1.0),
            end: AlignmentDirectional(0.64, 1.0),
          ),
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
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  wrapWithModel(
                    model: _model.iconButtonModel,
                    updateCallback: () => safeSetState(() {}),
                    child: IconButtonWidget(
                      buttonDiameter: 34.0,
                      borderColor:
                          FlutterFlowTheme.of(context).iconButtonOutline,
                      innerPadding: 5.0,
                      buttonColor: FlutterFlowTheme.of(context).iconButtonBG,
                      isGradient: false,
                      buttonIcon: Icon(
                        Icons.info_outline,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 14.0,
                      ),
                      isDisabled: false,
                      onTapAction: () async {},
                    ),
                  ),
                  if (widget!.label != null && widget!.label != '')
                    Expanded(
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 0.0, 0.0),
                        child: Text(
                          valueOrDefault<String>(
                            widget!.label,
                            '--',
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    fontSize: valueOrDefault<double>(
                                      widget!.labeSize,
                                      14.0,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                        ),
                      ),
                    ),
                  Text(
                    '${formatNumber(
                      _model.currentValue,
                      formatType: FormatType.custom,
                      format: '###',
                      locale: '',
                    )} INCHES',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: FlutterFlowTheme.of(context).textSecondary,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                child: Container(
                  width: double.infinity,
                  height: 50.0,
                  decoration: BoxDecoration(),
                  child: Container(
                    width: double.infinity,
                    child: Stack(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: double.infinity,
                              height: 1.0,
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context)
                                    .strokeSecondary,
                              ),
                            ),
                            Builder(
                              builder: (context) {
                                final rulerdata =
                                    _model.rulerValues.map((e) => e).toList();

                                return Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: List.generate(rulerdata.length,
                                      (rulerdataIndex) {
                                    final rulerdataItem =
                                        rulerdata[rulerdataIndex];
                                    return Container(
                                      width:
                                          _model.currentValue == rulerdataItem
                                              ? 2.0
                                              : 1.0,
                                      height: valueOrDefault<double>(
                                        (rulerdataItem == 17.0) ||
                                                (rulerdataItem == 27.0) ||
                                                (rulerdataItem == 37.0) ||
                                                (rulerdataItem == 47.0) ||
                                                (rulerdataItem == 57.0) ||
                                                (rulerdataItem == 67.0) ||
                                                (rulerdataItem == 77.0) ||
                                                (rulerdataItem == 87.0) ||
                                                (rulerdataItem == 97.0)
                                            ? 24.0
                                            : 14.0,
                                        14.0,
                                      ),
                                      decoration: BoxDecoration(
                                        color:
                                            _model.currentValue == rulerdataItem
                                                ? FlutterFlowTheme.of(context)
                                                    .iconSecondary
                                                : FlutterFlowTheme.of(context)
                                                    .strokeSecondary,
                                      ),
                                    );
                                  }),
                                );
                              },
                            ),
                          ],
                        ),
                        Opacity(
                          opacity: 0.0,
                          child: Slider(
                            activeColor: Colors.transparent,
                            inactiveColor:
                                FlutterFlowTheme.of(context).strokeSecondary,
                            min: 14.0,
                            max: 100.0,
                            value: _model.sliderValue ??= 14.0,
                            divisions: 86,
                            onChanged: (newValue) async {
                              newValue =
                                  double.parse(newValue.toStringAsFixed(2));
                              safeSetState(() => _model.sliderValue = newValue);
                              _model.currentValue = _model.sliderValue;
                              safeSetState(() {});
                              await widget.callbackAction?.call();
                            },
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
    );
  }
}
