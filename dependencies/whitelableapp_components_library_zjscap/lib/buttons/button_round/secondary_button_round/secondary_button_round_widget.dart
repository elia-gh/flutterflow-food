import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'secondary_button_round_model.dart';
export 'secondary_button_round_model.dart';

class SecondaryButtonRoundWidget extends StatefulWidget {
  const SecondaryButtonRoundWidget({
    super.key,
    this.buttonWidth,
    this.buttonHeight,
    this.isDisabled,
    Color? buttonBorderColor,
    this.onTap,
    required this.icon,
    Color? innerCircleColor,
    double? padding,
    Color? innerCircleBorderColor,
    this.innerCircleShadow,
  })  : this.buttonBorderColor = buttonBorderColor ?? const Color(0xFF6DAAFB),
        this.innerCircleColor = innerCircleColor ?? Colors.white,
        this.padding = padding ?? 5.0,
        this.innerCircleBorderColor = innerCircleBorderColor ?? Colors.white;

  final double? buttonWidth;
  final double? buttonHeight;
  final bool? isDisabled;
  final Color buttonBorderColor;
  final Future Function()? onTap;
  final Widget? icon;
  final Color innerCircleColor;
  final double padding;
  final Color innerCircleBorderColor;
  final Color? innerCircleShadow;

  @override
  State<SecondaryButtonRoundWidget> createState() =>
      _SecondaryButtonRoundWidgetState();
}

class _SecondaryButtonRoundWidgetState
    extends State<SecondaryButtonRoundWidget> {
  late SecondaryButtonRoundModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SecondaryButtonRoundModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: valueOrDefault<double>(
        widget!.isDisabled! ? 0.5 : 1.0,
        1.0,
      ),
      child: InkWell(
        splashColor: Colors.transparent,
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: () async {
          if (!widget!.isDisabled!) {
            await widget.onTap?.call();
          }
        },
        child: Container(
          width: valueOrDefault<double>(
            widget!.buttonWidth,
            50.0,
          ),
          height: valueOrDefault<double>(
            widget!.buttonHeight,
            50.0,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100.0),
            shape: BoxShape.rectangle,
            border: Border.all(
              color: valueOrDefault<Color>(
                widget!.buttonBorderColor,
                FlutterFlowTheme.of(context).iconButtonOutline,
              ),
              width: 1.0,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(valueOrDefault<double>(
                    widget!.padding,
                    5.0,
                  )),
                  child: Container(
                    width: 100.0,
                    height: 100.0,
                    decoration: BoxDecoration(
                      color: valueOrDefault<Color>(
                        widget!.innerCircleColor,
                        FlutterFlowTheme.of(context).buttonSecondary,
                      ),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 4.0,
                          color: valueOrDefault<Color>(
                            widget!.innerCircleShadow,
                            Color(0x053A0C38),
                          ),
                          offset: Offset(1.0, 0.0),
                        )
                      ],
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: valueOrDefault<Color>(
                          widget!.innerCircleBorderColor,
                          FlutterFlowTheme.of(context).buttonSecondary,
                        ),
                        width: 1.0,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Align(
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: widget!.icon!,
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
