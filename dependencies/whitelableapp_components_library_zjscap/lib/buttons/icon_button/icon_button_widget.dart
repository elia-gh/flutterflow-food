import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'icon_button_model.dart';
export 'icon_button_model.dart';

class IconButtonWidget extends StatefulWidget {
  const IconButtonWidget({
    super.key,
    this.buttonDiameter,
    this.borderColor,
    this.innerPadding,
    bool? isGradient,
    this.buttonIcon,
    this.gradientColor1,
    this.gradientColor2,
    this.onTapAction,
    bool? isDisabled,
    this.gradientAngleDegrees,
    this.buttonColor,
    this.buttonGradientColorLeft,
    this.buttonGradientColorRight,
    this.borderWidth,
  })  : this.isGradient = isGradient ?? false,
        this.isDisabled = isDisabled ?? false;

  final double? buttonDiameter;
  final Color? borderColor;
  final double? innerPadding;
  final bool isGradient;
  final Widget? buttonIcon;
  final Color? gradientColor1;
  final Color? gradientColor2;
  final Future Function()? onTapAction;
  final bool isDisabled;
  final double? gradientAngleDegrees;
  final Color? buttonColor;
  final Color? buttonGradientColorLeft;
  final Color? buttonGradientColorRight;
  final double? borderWidth;

  @override
  State<IconButtonWidget> createState() => _IconButtonWidgetState();
}

class _IconButtonWidgetState extends State<IconButtonWidget> {
  late IconButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => IconButtonModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        if (widget!.isDisabled == true) {
          return;
        }

        await widget.onTapAction?.call();
      },
      child: Container(
        width: valueOrDefault<double>(
          widget!.buttonDiameter,
          44.0,
        ),
        height: valueOrDefault<double>(
          widget!.buttonDiameter,
          44.0,
        ),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: valueOrDefault<Color>(
              widget!.borderColor,
              FlutterFlowTheme.of(context).strokeButtonSecondary,
            ),
            width: valueOrDefault<double>(
              widget!.borderWidth,
              1.0,
            ),
          ),
        ),
        alignment: AlignmentDirectional(0.0, 0.0),
        child: Builder(
          builder: (context) {
            if (widget!.isGradient == true) {
              return Padding(
                padding: EdgeInsets.all(valueOrDefault<double>(
                  widget!.innerPadding,
                  5.0,
                )),
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 0.0,
                        color: FlutterFlowTheme.of(context).dropShadowXs,
                        offset: Offset(
                          0.0,
                          1.0,
                        ),
                        spreadRadius: 0.0,
                      )
                    ],
                    gradient: LinearGradient(
                      colors: [
                        valueOrDefault<Color>(
                          widget!.gradientColor1,
                          FlutterFlowTheme.of(context).bGPopupGradientTop,
                        ),
                        valueOrDefault<Color>(
                          widget!.gradientColor2,
                          FlutterFlowTheme.of(context).bGPopupGradientBottom,
                        )
                      ],
                      stops: [0.0, 1.0],
                      begin: AlignmentDirectional(
                          computeGradientAlignmentX(valueOrDefault<double>(
                            widget!.gradientAngleDegrees,
                            0.0,
                          )),
                          computeGradientAlignmentY(valueOrDefault<double>(
                            widget!.gradientAngleDegrees,
                            0.0,
                          ))),
                      end: AlignmentDirectional(
                          -1 *
                              computeGradientAlignmentX(valueOrDefault<double>(
                                widget!.gradientAngleDegrees,
                                0.0,
                              )),
                          -1 *
                              computeGradientAlignmentY(valueOrDefault<double>(
                                widget!.gradientAngleDegrees,
                                0.0,
                              ))),
                    ),
                    shape: BoxShape.circle,
                  ),
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: widget!.buttonIcon!,
                ),
              );
            } else {
              return Padding(
                padding: EdgeInsets.all(valueOrDefault<double>(
                  widget!.innerPadding,
                  5.0,
                )),
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        valueOrDefault<Color>(
                          widget!.buttonGradientColorLeft,
                          FlutterFlowTheme.of(context).bGPopupGradientTop,
                        ),
                        valueOrDefault<Color>(
                          widget!.buttonGradientColorRight,
                          FlutterFlowTheme.of(context).bGPopupGradientBottom,
                        )
                      ],
                      stops: [0.0, 1.0],
                      begin: AlignmentDirectional(0.0, -1.0),
                      end: AlignmentDirectional(0, 1.0),
                    ),
                    shape: BoxShape.circle,
                  ),
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Align(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: widget!.buttonIcon!,
                  ),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
