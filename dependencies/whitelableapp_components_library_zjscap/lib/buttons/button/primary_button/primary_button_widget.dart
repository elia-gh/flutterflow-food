import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'primary_button_model.dart';
export 'primary_button_model.dart';

class PrimaryButtonWidget extends StatefulWidget {
  const PrimaryButtonWidget({
    super.key,
    this.buttonWidth,
    this.buttonHeight,
    String? buttonName,
    this.isDisabled,
    double? buttonFontSize,
    this.onTap,
    this.borderColor,
    this.buttonGradientColor1,
    this.buttonGradientColor2,
    this.textColor,
  })  : this.buttonName = buttonName ?? 'button label',
        this.buttonFontSize = buttonFontSize ?? 16.0;

  final double? buttonWidth;
  final double? buttonHeight;
  final String buttonName;
  final bool? isDisabled;
  final double buttonFontSize;
  final Future Function()? onTap;
  final Color? borderColor;
  final Color? buttonGradientColor1;
  final Color? buttonGradientColor2;
  final Color? textColor;

  @override
  State<PrimaryButtonWidget> createState() => _PrimaryButtonWidgetState();
}

class _PrimaryButtonWidgetState extends State<PrimaryButtonWidget> {
  late PrimaryButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PrimaryButtonModel());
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
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100.0),
          border: Border.all(
            color: valueOrDefault<Color>(
              widget!.borderColor,
              FlutterFlowTheme.of(context).strokeButtonSecondary,
            ),
          ),
        ),
        child: Padding(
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
                    widget!.buttonGradientColor1,
                    FlutterFlowTheme.of(context).buttonPrimary2,
                  ),
                  valueOrDefault<Color>(
                    widget!.buttonGradientColor2,
                    FlutterFlowTheme.of(context).buttonPrimary1,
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
              text: widget!.buttonName,
              options: FFButtonOptions(
                width: widget!.buttonWidth,
                height: widget!.buttonHeight,
                padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                color: Colors.transparent,
                textStyle: FlutterFlowTheme.of(context).labelLarge.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: valueOrDefault<Color>(
                        widget!.textColor,
                        FlutterFlowTheme.of(context).textWhite,
                      ),
                      fontSize: valueOrDefault<double>(
                        widget!.buttonFontSize,
                        14.0,
                      ),
                      letterSpacing: 0.0,
                    ),
                elevation: 0.0,
                borderRadius: BorderRadius.circular(8.0),
                hoverColor: Colors.transparent,
                hoverBorderSide: BorderSide(
                  color: Colors.transparent,
                ),
                hoverElevation: 0.0,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
