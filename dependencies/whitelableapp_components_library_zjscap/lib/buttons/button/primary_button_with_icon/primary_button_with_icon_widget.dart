import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'primary_button_with_icon_model.dart';
export 'primary_button_with_icon_model.dart';

class PrimaryButtonWithIconWidget extends StatefulWidget {
  const PrimaryButtonWithIconWidget({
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
    this.icon,
    this.borderColor,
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
  final Widget? icon;
  final Color? borderColor;

  @override
  State<PrimaryButtonWithIconWidget> createState() =>
      _PrimaryButtonWithIconWidgetState();
}

class _PrimaryButtonWithIconWidgetState
    extends State<PrimaryButtonWithIconWidget> {
  late PrimaryButtonWithIconModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PrimaryButtonWithIconModel());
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
        width: widget!.buttonWidth,
        height: widget!.buttonHeight,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(58.0),
          border: Border.all(
            color: valueOrDefault<Color>(
              widget!.borderColor,
              FlutterFlowTheme.of(context).strokeButtonSecondary,
            ),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(4.0),
          child: Container(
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
                )
              ],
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
              onPressed: () async {
                await widget.onTap?.call();
              },
              text: widget!.buttonName!,
              icon: widget!.icon,
              options: FFButtonOptions(
                padding: EdgeInsets.all(10.0),
                iconAlignment: IconAlignment.start,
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
              showLoadingIndicator: false,
            ),
          ),
        ),
      ),
    );
  }
}
