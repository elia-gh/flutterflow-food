import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'primary_button_gradient_model.dart';
export 'primary_button_gradient_model.dart';

class PrimaryButtonGradientWidget extends StatefulWidget {
  const PrimaryButtonGradientWidget({
    super.key,
    this.buttonWidth,
    this.buttonHeight,
    this.buttonName,
    this.isDisabled,
    int? buttonFontSize,
    this.onTap,
    this.color1,
    this.color2,
    this.gradientAngle,
    this.textColor,
  }) : this.buttonFontSize = buttonFontSize ?? 16;

  final double? buttonWidth;
  final double? buttonHeight;
  final String? buttonName;
  final bool? isDisabled;
  final int buttonFontSize;
  final Future Function()? onTap;
  final Color? color1;
  final Color? color2;
  final double? gradientAngle;
  final Color? textColor;

  @override
  State<PrimaryButtonGradientWidget> createState() =>
      _PrimaryButtonGradientWidgetState();
}

class _PrimaryButtonGradientWidgetState
    extends State<PrimaryButtonGradientWidget> {
  late PrimaryButtonGradientModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PrimaryButtonGradientModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokeSecondary,
          width: 1.0,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(5.0, 5.0, 5.0, 5.0),
            child: Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    blurRadius: 4.0,
                    color: FlutterFlowTheme.of(context).dropShadowS2,
                    offset: Offset(
                      2.0,
                      2.0,
                    ),
                  )
                ],
                gradient: LinearGradient(
                  colors: [
                    valueOrDefault<Color>(
                      widget!.color2,
                      FlutterFlowTheme.of(context).gradientAI0,
                    ),
                    valueOrDefault<Color>(
                      widget!.color1,
                      FlutterFlowTheme.of(context).gradientAI100,
                    )
                  ],
                  stops: [0.0, 1.0],
                  begin: AlignmentDirectional(
                      computeGradientAlignmentX(valueOrDefault<double>(
                        widget!.gradientAngle,
                        180.0,
                      )),
                      computeGradientAlignmentY(valueOrDefault<double>(
                        widget!.gradientAngle,
                        180.0,
                      ))),
                  end: AlignmentDirectional(
                      -1 *
                          computeGradientAlignmentX(valueOrDefault<double>(
                            widget!.gradientAngle,
                            180.0,
                          )),
                      -1 *
                          computeGradientAlignmentY(valueOrDefault<double>(
                            widget!.gradientAngle,
                            180.0,
                          ))),
                ),
                borderRadius: BorderRadius.circular(58.0),
              ),
              child: FFButtonWidget(
                onPressed: widget!.isDisabled!
                    ? null
                    : () async {
                        await widget.onTap?.call();
                      },
                text: widget!.buttonName!,
                options: FFButtonOptions(
                  width: widget!.buttonWidth,
                  height: widget!.buttonHeight,
                  padding: EdgeInsetsDirectional.fromSTEB(12.0, 4.0, 12.0, 4.0),
                  iconPadding:
                      EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                  color: Colors.transparent,
                  textStyle: FlutterFlowTheme.of(context).labelLarge.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        color: valueOrDefault<Color>(
                          widget!.textColor,
                          FlutterFlowTheme.of(context).textPrimary,
                        ),
                        fontSize: valueOrDefault<double>(
                          widget!.buttonFontSize.toDouble(),
                          14.0,
                        ),
                        letterSpacing: 0.0,
                      ),
                  elevation: 0.0,
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
