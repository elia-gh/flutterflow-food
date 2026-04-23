import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'toggle_card_model.dart';
export 'toggle_card_model.dart';

class ToggleCardWidget extends StatefulWidget {
  const ToggleCardWidget({
    super.key,
    this.containerWidth,
    this.containerRadius,
    this.innerContainerBGStart,
    this.innerContainerBGEnd,
    this.innerContainerRadius,
    this.innerContainerPadding,
    this.outerContainerBG,
    this.outerContainerBorderColor,
    this.outerContainerBorderWidth,
    this.innerBorderColor,
    this.innerBorderWidth,
    bool? switchValue,
    this.icon,
    bool? noBorder,
    this.boldText,
    this.normalText,
  })  : this.switchValue = switchValue ?? false,
        this.noBorder = noBorder ?? false;

  final double? containerWidth;
  final double? containerRadius;
  final Color? innerContainerBGStart;
  final Color? innerContainerBGEnd;
  final double? innerContainerRadius;
  final double? innerContainerPadding;
  final Color? outerContainerBG;
  final Color? outerContainerBorderColor;
  final double? outerContainerBorderWidth;
  final Color? innerBorderColor;
  final double? innerBorderWidth;
  final bool switchValue;
  final Widget? icon;
  final bool noBorder;
  final String? boldText;
  final String? normalText;

  @override
  State<ToggleCardWidget> createState() => _ToggleCardWidgetState();
}

class _ToggleCardWidgetState extends State<ToggleCardWidget> {
  late ToggleCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ToggleCardModel());

    _model.switchValue = false;
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: !widget!.noBorder,
      child: Container(
        decoration: BoxDecoration(
          color: valueOrDefault<Color>(
            widget!.outerContainerBG,
            FlutterFlowTheme.of(context).bGSubcardPrimary,
          ),
          borderRadius: BorderRadius.circular(valueOrDefault<double>(
            widget!.containerRadius,
            18.0,
          )),
          border: Border.all(
            color: valueOrDefault<Color>(
              widget!.outerContainerBorderColor,
              FlutterFlowTheme.of(context).strokePrimary,
            ),
            width: valueOrDefault<double>(
              widget!.outerContainerBorderWidth,
              2.0,
            ),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(valueOrDefault<double>(
            widget!.noBorder
                ? 0.0
                : valueOrDefault<double>(
                    widget!.innerContainerPadding,
                    8.0,
                  ),
            0.0,
          )),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  valueOrDefault<Color>(
                    widget!.innerContainerBGStart,
                    FlutterFlowTheme.of(context).cardGradient1,
                  ),
                  valueOrDefault<Color>(
                    widget!.innerContainerBGEnd,
                    FlutterFlowTheme.of(context).cardGradient2,
                  )
                ],
                stops: [0.0, 1.0],
                begin: AlignmentDirectional(-1.0, 0.0),
                end: AlignmentDirectional(1.0, 0),
              ),
              borderRadius: BorderRadius.circular(valueOrDefault<double>(
                widget!.innerContainerRadius,
                12.0,
              )),
              border: Border.all(
                color: valueOrDefault<Color>(
                  widget!.innerBorderColor,
                  FlutterFlowTheme.of(context).strokePrimary,
                ),
                width: valueOrDefault<double>(
                  widget!.innerBorderWidth,
                  2.0,
                ),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(valueOrDefault<double>(
                widget!.innerContainerPadding,
                16.0,
              )),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  wrapWithModel(
                    model: _model.iconButtonModel,
                    updateCallback: () => safeSetState(() {}),
                    child: IconButtonWidget(
                      buttonDiameter: 28.0,
                      borderColor:
                          FlutterFlowTheme.of(context).strokeButtonSecondary,
                      innerPadding: 2.0,
                      isGradient: true,
                      buttonIcon: widget!.icon,
                      gradientColor1:
                          FlutterFlowTheme.of(context).bGPopupGradientTop,
                      gradientColor2:
                          FlutterFlowTheme.of(context).bGPopupGradientBottom,
                      isDisabled: false,
                      onTapAction: () async {},
                    ),
                  ),
                  Flexible(
                    child: RichText(
                      textScaler: MediaQuery.of(context).textScaler,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: widget!.boldText!,
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: FlutterFlowTheme.of(context)
                                      .textSecondary,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          TextSpan(
                            text: widget!.normalText!,
                            style: GoogleFonts.roboto(
                              color: FlutterFlowTheme.of(context).textSecondary,
                              fontSize: 14.0,
                            ),
                          )
                        ],
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              letterSpacing: 0.0,
                            ),
                      ),
                    ),
                  ),
                  Switch.adaptive(
                    value: _model.switchValue!,
                    onChanged: (newValue) async {
                      safeSetState(() => _model.switchValue = newValue!);
                    },
                    activeColor: FlutterFlowTheme.of(context).grayWhite,
                    activeTrackColor: Color(0xFF6C85A4),
                    inactiveTrackColor:
                        FlutterFlowTheme.of(context).iconDisabled,
                    inactiveThumbColor: FlutterFlowTheme.of(context).grayWhite,
                  ),
                ].divide(SizedBox(width: 12.0)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
