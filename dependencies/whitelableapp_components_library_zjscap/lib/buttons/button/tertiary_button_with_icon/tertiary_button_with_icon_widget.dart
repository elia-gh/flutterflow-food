import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'tertiary_button_with_icon_model.dart';
export 'tertiary_button_with_icon_model.dart';

class TertiaryButtonWithIconWidget extends StatefulWidget {
  const TertiaryButtonWithIconWidget({
    super.key,
    this.buttonWidth,
    this.buttonHeight,
    this.buttonName,
    this.isDisabled,
    int? buttonFontSize,
    this.onTap,
    this.icon,
    this.borderColor,
    this.textColor,
  }) : this.buttonFontSize = buttonFontSize ?? 16;

  final double? buttonWidth;
  final double? buttonHeight;
  final String? buttonName;
  final bool? isDisabled;
  final int buttonFontSize;
  final Future Function()? onTap;
  final Widget? icon;
  final Color? borderColor;
  final Color? textColor;

  @override
  State<TertiaryButtonWithIconWidget> createState() =>
      _TertiaryButtonWithIconWidgetState();
}

class _TertiaryButtonWithIconWidgetState
    extends State<TertiaryButtonWithIconWidget> {
  late TertiaryButtonWithIconModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TertiaryButtonWithIconModel());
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
          boxShadow: [
            BoxShadow(
              blurRadius: 0.0,
              color: FlutterFlowTheme.of(context).dropShadowXs,
              offset: Offset(
                0.47,
                0.47,
              ),
              spreadRadius: 0.0,
            )
          ],
          borderRadius: BorderRadius.circular(100.0),
          border: Border.all(
            color: valueOrDefault<Color>(
              widget!.borderColor,
              FlutterFlowTheme.of(context).strokeButtonSecondary,
            ),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.all(5.0),
              child: Container(
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).buttonSecondaryDefault,
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 4.0,
                      color: FlutterFlowTheme.of(context).dropShadowS2,
                      offset: Offset(
                        2.0,
                        2.0,
                      ),
                      spreadRadius: 0.0,
                    )
                  ],
                  borderRadius: BorderRadius.circular(50.0),
                ),
                child: FFButtonWidget(
                  onPressed: widget!.isDisabled!
                      ? null
                      : () async {
                          await widget.onTap?.call();
                        },
                  text: widget!.buttonName!,
                  icon: widget!.icon,
                  options: FFButtonOptions(
                    width: widget!.buttonWidth,
                    height: widget!.buttonHeight,
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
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
                            16.0,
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
      ),
    );
  }
}
