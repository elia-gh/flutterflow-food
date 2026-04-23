import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'secondary_button_model.dart';
export 'secondary_button_model.dart';

class SecondaryButtonWidget extends StatefulWidget {
  const SecondaryButtonWidget({
    super.key,
    this.buttonName,
    this.isDisabled,
    this.buttonFontSize,
    this.onTap,
    this.buttonWidth,
    this.buttonHeight,
    bool? hasIcon,
    this.icon,
    this.buttonColor,
    this.borderColor,
  }) : this.hasIcon = hasIcon ?? false;

  final String? buttonName;
  final bool? isDisabled;
  final double? buttonFontSize;
  final Future Function()? onTap;
  final double? buttonWidth;
  final double? buttonHeight;
  final bool hasIcon;
  final Widget? icon;
  final Color? buttonColor;
  final Color? borderColor;

  @override
  State<SecondaryButtonWidget> createState() => _SecondaryButtonWidgetState();
}

class _SecondaryButtonWidgetState extends State<SecondaryButtonWidget> {
  late SecondaryButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SecondaryButtonModel());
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
          borderRadius: BorderRadius.circular(58.0),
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
              color: valueOrDefault<Color>(
                widget!.buttonColor,
                FlutterFlowTheme.of(context).buttonSecondaryDefault,
              ),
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
              borderRadius: BorderRadius.circular(58.0),
            ),
            child: Builder(
              builder: (context) {
                if (!widget!.hasIcon) {
                  return FFButtonWidget(
                    onPressed: widget!.isDisabled!
                        ? null
                        : () async {
                            await widget.onTap?.call();
                          },
                    text: widget!.buttonName!,
                    options: FFButtonOptions(
                      width: widget!.buttonWidth,
                      height: widget!.buttonHeight,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: Colors.transparent,
                      textStyle: FlutterFlowTheme.of(context)
                          .labelLarge
                          .override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: FlutterFlowTheme.of(context).textPrimary,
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
                  );
                } else {
                  return FFButtonWidget(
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
                          EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: Colors.transparent,
                      textStyle: FlutterFlowTheme.of(context)
                          .labelLarge
                          .override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: FlutterFlowTheme.of(context).textPrimary,
                            fontSize: valueOrDefault<double>(
                              widget!.buttonFontSize,
                              14.0,
                            ),
                            letterSpacing: 0.0,
                          ),
                      elevation: 0.0,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  );
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
