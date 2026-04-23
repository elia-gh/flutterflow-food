import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'default_button_round_white_model.dart';
export 'default_button_round_white_model.dart';

class DefaultButtonRoundWhiteWidget extends StatefulWidget {
  const DefaultButtonRoundWhiteWidget({
    super.key,
    this.buttonDiameter,
    this.buttonHeight,
    this.isDisabled,
    Color? buttonBorderColor,
    this.onTap,
    required this.icon,
    Color? boxShadowColor,
    this.buttonColor,
  })  : this.buttonBorderColor = buttonBorderColor ?? const Color(0xFF6DAAFB),
        this.boxShadowColor = boxShadowColor ?? const Color(0xB2FFFFFF);

  final double? buttonDiameter;
  final double? buttonHeight;
  final bool? isDisabled;
  final Color buttonBorderColor;
  final Future Function()? onTap;
  final Widget? icon;
  final Color boxShadowColor;
  final Color? buttonColor;

  @override
  State<DefaultButtonRoundWhiteWidget> createState() =>
      _DefaultButtonRoundWhiteWidgetState();
}

class _DefaultButtonRoundWhiteWidgetState
    extends State<DefaultButtonRoundWhiteWidget> {
  late DefaultButtonRoundWhiteModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DefaultButtonRoundWhiteModel());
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
      child: Container(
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
                  48.0,
                ),
                height: valueOrDefault<double>(
                  widget!.buttonDiameter,
                  48.0,
                ),
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 16.0,
                      color: valueOrDefault<Color>(
                        widget!.boxShadowColor,
                        Color(0xB2FFFFFF),
                      ),
                    )
                  ],
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: valueOrDefault<Color>(
                      widget!.buttonBorderColor,
                      FlutterFlowTheme.of(context).strokeSecondary,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Padding(
                          padding: EdgeInsets.all(4.0),
                          child: Container(
                            width: 100.0,
                            height: 100.0,
                            decoration: BoxDecoration(
                              color: valueOrDefault<Color>(
                                widget!.buttonColor,
                                FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 4.0,
                                  color: Color(0xB2DAE5ED),
                                  offset: Offset(
                                    2.0,
                                    2.0,
                                  ),
                                )
                              ],
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: valueOrDefault<Color>(
                                  widget!.buttonColor,
                                  FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                ),
                                width: 1.0,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Padding(
                                    padding: EdgeInsets.all(5.0),
                                    child: Stack(
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      children: [
                                        Align(
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: widget!.icon!,
                                        ),
                                      ],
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
              ),
            ),
          ],
        ),
      ),
    );
  }
}
