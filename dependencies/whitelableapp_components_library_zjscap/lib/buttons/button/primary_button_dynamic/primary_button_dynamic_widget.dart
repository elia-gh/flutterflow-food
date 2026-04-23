import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'primary_button_dynamic_model.dart';
export 'primary_button_dynamic_model.dart';

class PrimaryButtonDynamicWidget extends StatefulWidget {
  const PrimaryButtonDynamicWidget({
    super.key,
    this.buttonWidth,
    this.buttonHeight,
    this.buttonName,
    this.isDisabled,
    int? buttonFontSize,
    this.onTap,
    this.px,
    this.py,
    this.color1,
    this.color2,
    this.textColor,
    this.boxShadow,
  }) : this.buttonFontSize = buttonFontSize ?? 16;

  final double? buttonWidth;
  final double? buttonHeight;
  final String? buttonName;
  final bool? isDisabled;
  final int buttonFontSize;
  final Future Function()? onTap;
  final double? px;
  final double? py;
  final Color? color1;
  final Color? color2;
  final Color? textColor;
  final Color? boxShadow;

  @override
  State<PrimaryButtonDynamicWidget> createState() =>
      _PrimaryButtonDynamicWidgetState();
}

class _PrimaryButtonDynamicWidgetState
    extends State<PrimaryButtonDynamicWidget> {
  late PrimaryButtonDynamicModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PrimaryButtonDynamicModel());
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
      child: Container(
        height: widget!.buttonHeight,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              blurRadius: 0.0,
              color: valueOrDefault<Color>(
                widget!.boxShadow,
                FlutterFlowTheme.of(context).dropShadowS2,
              ),
              offset: Offset(
                0.47,
                0.47,
              ),
              spreadRadius: 0.0,
            )
          ],
          borderRadius: BorderRadius.circular(58.0),
          border: Border.all(
            color: FlutterFlowTheme.of(context).strokeSecondary,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(4.0),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  valueOrDefault<Color>(
                    widget!.color1,
                    FlutterFlowTheme.of(context).buttonPrimary1,
                  ),
                  valueOrDefault<Color>(
                    widget!.color2,
                    FlutterFlowTheme.of(context).buttonPrimary2,
                  )
                ],
                stops: [0.0, 1.0],
                begin: AlignmentDirectional(0.0, 1.0),
                end: AlignmentDirectional(0, -1.0),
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
                padding: EdgeInsetsDirectional.fromSTEB(
                    valueOrDefault<double>(
                      widget!.px,
                      0.0,
                    ),
                    valueOrDefault<double>(
                      widget!.py,
                      0.0,
                    ),
                    valueOrDefault<double>(
                      widget!.px,
                      0.0,
                    ),
                    valueOrDefault<double>(
                      widget!.py,
                      0.0,
                    )),
                iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                color: Colors.transparent,
                textStyle: FlutterFlowTheme.of(context).labelLarge.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: valueOrDefault<Color>(
                        widget!.textColor,
                        FlutterFlowTheme.of(context).secondaryBackground,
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
      ),
    );
  }
}
