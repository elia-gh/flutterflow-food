import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'primary_button_round_model.dart';
export 'primary_button_round_model.dart';

class PrimaryButtonRoundWidget extends StatefulWidget {
  const PrimaryButtonRoundWidget({
    super.key,
    this.buttonDiameter,
    this.isDisabled,
    Color? buttonBorderColor,
    this.onTap,
    this.icon,
    this.boxShadow,
    this.buttonGradient1,
    this.buttonGradient2,
    this.innerButtonDiameter,
    this.innerPadding,
  }) : this.buttonBorderColor = buttonBorderColor ?? const Color(0xFF6DAAFB);

  final double? buttonDiameter;
  final bool? isDisabled;
  final Color buttonBorderColor;
  final Future Function()? onTap;
  final Widget? icon;
  final Color? boxShadow;
  final Color? buttonGradient1;
  final Color? buttonGradient2;
  final double? innerButtonDiameter;
  final double? innerPadding;

  @override
  State<PrimaryButtonRoundWidget> createState() =>
      _PrimaryButtonRoundWidgetState();
}

class _PrimaryButtonRoundWidgetState extends State<PrimaryButtonRoundWidget> {
  late PrimaryButtonRoundModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PrimaryButtonRoundModel());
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
        if (!widget!.isDisabled!) {
          await widget.onTap?.call();
        }
      },
      child: Stack(
        children: [
          Opacity(
            opacity: valueOrDefault<double>(
              widget!.isDisabled! ? 0.5 : 1.0,
              1.0,
            ),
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
                    widget!.buttonBorderColor,
                    FlutterFlowTheme.of(context).strokeButtonSecondary,
                  ),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(valueOrDefault<double>(
                  widget!.innerPadding,
                  5.0,
                )),
                child: Container(
                  width: valueOrDefault<double>(
                    widget!.innerButtonDiameter,
                    44.0,
                  ),
                  height: valueOrDefault<double>(
                    widget!.innerButtonDiameter,
                    44.0,
                  ),
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 4.0,
                        color: valueOrDefault<Color>(
                          widget!.boxShadow,
                          FlutterFlowTheme.of(context).dropShadowS2,
                        ),
                        offset: Offset(
                          2.0,
                          2.0,
                        ),
                        spreadRadius: 0.0,
                      )
                    ],
                    gradient: LinearGradient(
                      colors: [
                        valueOrDefault<Color>(
                          widget!.buttonGradient1,
                          FlutterFlowTheme.of(context).buttonPrimary2,
                        ),
                        valueOrDefault<Color>(
                          widget!.buttonGradient2,
                          FlutterFlowTheme.of(context).buttonPrimary1,
                        )
                      ],
                      stops: [0.0, 1.0],
                      begin: AlignmentDirectional(0.0, 1.0),
                      end: AlignmentDirectional(0, -1.0),
                    ),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: FlutterFlowTheme.of(context).strokePrimary,
                      width: 1.0,
                    ),
                  ),
                  child: Align(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: widget!.icon!,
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
