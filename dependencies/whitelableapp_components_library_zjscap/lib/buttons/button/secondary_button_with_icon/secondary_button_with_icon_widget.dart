import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'secondary_button_with_icon_model.dart';
export 'secondary_button_with_icon_model.dart';

class SecondaryButtonWithIconWidget extends StatefulWidget {
  const SecondaryButtonWithIconWidget({
    super.key,
    this.buttonName,
    this.isDisabled,
    int? buttonFontSize,
    this.onTap,
    this.dropShadow,
    this.buttonWidth,
    this.buttonHeight,
    this.icon,
    this.borderColor,
    this.innerContainerColor,
    this.buttonNameColor,
  }) : this.buttonFontSize = buttonFontSize ?? 16;

  final String? buttonName;
  final bool? isDisabled;
  final int buttonFontSize;
  final Future Function()? onTap;
  final Color? dropShadow;
  final double? buttonWidth;
  final double? buttonHeight;
  final Widget? icon;
  final Color? borderColor;
  final Color? innerContainerColor;
  final Color? buttonNameColor;

  @override
  State<SecondaryButtonWithIconWidget> createState() =>
      _SecondaryButtonWithIconWidgetState();
}

class _SecondaryButtonWithIconWidgetState
    extends State<SecondaryButtonWithIconWidget> {
  late SecondaryButtonWithIconModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SecondaryButtonWithIconModel());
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
          borderRadius: BorderRadius.circular(58.0),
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
              padding: EdgeInsets.all(4.0),
              child: Container(
                width: widget!.buttonWidth,
                height: widget!.buttonHeight,
                decoration: BoxDecoration(
                  color: valueOrDefault<Color>(
                    widget!.innerContainerColor,
                    FlutterFlowTheme.of(context).buttonSecondaryDefault,
                  ),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 4.0,
                      color: valueOrDefault<Color>(
                        widget!.dropShadow,
                        FlutterFlowTheme.of(context).dropShadowS2,
                      ),
                      offset: Offset(
                        2.0,
                        2.0,
                      ),
                      spreadRadius: 0.0,
                    )
                  ],
                  borderRadius: BorderRadius.circular(58.0),
                ),
                child: FFButtonWidget(
                  onPressed: () async {
                    await widget.onTap?.call();
                  },
                  text: widget!.buttonName!,
                  icon: widget!.icon,
                  options: FFButtonOptions(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    iconAlignment: IconAlignment.start,
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    color: Colors.transparent,
                    textStyle: FlutterFlowTheme.of(context).labelLarge.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: valueOrDefault<Color>(
                            widget!.buttonNameColor,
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
      ),
    );
  }
}
