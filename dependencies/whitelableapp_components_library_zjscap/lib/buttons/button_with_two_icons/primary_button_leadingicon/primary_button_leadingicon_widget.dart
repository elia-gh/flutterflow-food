import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'primary_button_leadingicon_model.dart';
export 'primary_button_leadingicon_model.dart';

class PrimaryButtonLeadingiconWidget extends StatefulWidget {
  const PrimaryButtonLeadingiconWidget({
    super.key,
    this.buttonWidth,
    this.buttonHeight,
    this.buttonName,
    this.isDisabled,
    int? buttonFontSize,
    this.onTap,
    this.icon,
    this.buttonBorderColor,
    this.innerPadding,
  }) : this.buttonFontSize = buttonFontSize ?? 16;

  final double? buttonWidth;
  final double? buttonHeight;
  final String? buttonName;
  final bool? isDisabled;
  final int buttonFontSize;
  final Future Function()? onTap;
  final Widget? icon;
  final Color? buttonBorderColor;
  final double? innerPadding;

  @override
  State<PrimaryButtonLeadingiconWidget> createState() =>
      _PrimaryButtonLeadingiconWidgetState();
}

class _PrimaryButtonLeadingiconWidgetState
    extends State<PrimaryButtonLeadingiconWidget> {
  late PrimaryButtonLeadingiconModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PrimaryButtonLeadingiconModel());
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
      child: InkWell(
        splashColor: Colors.transparent,
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: () async {
          await widget.onTap?.call();
        },
        child: Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                blurRadius: 4.0,
                color: FlutterFlowTheme.of(context).dropShadowXs,
                offset: Offset(
                  0.0,
                  2.0,
                ),
              )
            ],
            borderRadius: BorderRadius.circular(100.0),
            border: Border.all(
              color: valueOrDefault<Color>(
                widget!.buttonBorderColor,
                FlutterFlowTheme.of(context).strokeButtonSecondary,
              ),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.all(valueOrDefault<double>(
                  widget!.innerPadding,
                  4.0,
                )),
                child: Container(
                  width: widget!.buttonWidth,
                  height: widget!.buttonHeight,
                  decoration: BoxDecoration(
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
                    gradient: LinearGradient(
                      colors: [
                        FlutterFlowTheme.of(context).buttonPrimaryDefault2,
                        FlutterFlowTheme.of(context).buttonPrimaryDefault
                      ],
                      stops: [1.0, 1.0],
                      begin: AlignmentDirectional(0.0, -1.0),
                      end: AlignmentDirectional(0, 1.0),
                    ),
                    borderRadius: BorderRadius.circular(58.0),
                  ),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        widget!.icon!,
                        Text(
                          valueOrDefault<String>(
                            widget!.buttonName,
                            'buttonName',
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                        ),
                      ].divide(SizedBox(width: 1.0)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
