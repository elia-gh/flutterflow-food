import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'primary_button_gradient_tri_color_model.dart';
export 'primary_button_gradient_tri_color_model.dart';

class PrimaryButtonGradientTriColorWidget extends StatefulWidget {
  const PrimaryButtonGradientTriColorWidget({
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
    this.color3,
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
  final Color? color3;

  @override
  State<PrimaryButtonGradientTriColorWidget> createState() =>
      _PrimaryButtonGradientTriColorWidgetState();
}

class _PrimaryButtonGradientTriColorWidgetState
    extends State<PrimaryButtonGradientTriColorWidget> {
  late PrimaryButtonGradientTriColorModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PrimaryButtonGradientTriColorModel());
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
          color: Color(0x08FFFFFF),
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
                    color: Color(0x80000000),
                    offset: Offset(
                      1.0,
                      2.0,
                    ),
                  )
                ],
                gradient: LinearGradient(
                  colors: [
                    valueOrDefault<Color>(
                      widget!.color1,
                      Color(0xFF8B681E),
                    ),
                    valueOrDefault<Color>(
                      widget!.color2,
                      Color(0xFFC3A152),
                    ),
                    valueOrDefault<Color>(
                      widget!.color3,
                      Color(0xFF8B681E),
                    )
                  ],
                  stops: [0.0, 0.5, 1.0],
                  begin: AlignmentDirectional(
                      computeGradientAlignmentX(valueOrDefault<double>(
                        widget!.gradientAngle,
                        135.0,
                      )),
                      computeGradientAlignmentY(valueOrDefault<double>(
                        widget!.gradientAngle,
                        135.0,
                      ))),
                  end: AlignmentDirectional(
                      -1 *
                          computeGradientAlignmentX(valueOrDefault<double>(
                            widget!.gradientAngle,
                            135.0,
                          )),
                      -1 *
                          computeGradientAlignmentY(valueOrDefault<double>(
                            widget!.gradientAngle,
                            135.0,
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
                        fontWeight: FontWeight.w600,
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
