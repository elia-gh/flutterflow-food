import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'button_v2_model.dart';
export 'button_v2_model.dart';

class ButtonV2Widget extends StatefulWidget {
  const ButtonV2Widget({
    super.key,
    this.borderColor,
    this.buttonColor,
    this.buttonLabel,
    this.labelColor,
    this.labelFontSize,
    this.icon,
    this.buttonGradient1,
    this.buttonGradient2,
    this.onTapAction,
  });

  final Color? borderColor;
  final Color? buttonColor;
  final String? buttonLabel;
  final Color? labelColor;
  final double? labelFontSize;
  final Widget? icon;
  final Color? buttonGradient1;
  final Color? buttonGradient2;
  final Future Function()? onTapAction;

  @override
  State<ButtonV2Widget> createState() => _ButtonV2WidgetState();
}

class _ButtonV2WidgetState extends State<ButtonV2Widget> {
  late ButtonV2Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ButtonV2Model());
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
        await widget.onTapAction?.call();
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50.0),
          border: Border.all(
            color: valueOrDefault<Color>(
              widget!.borderColor,
              FlutterFlowTheme.of(context).strokeButtonSecondary,
            ),
          ),
        ),
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.all(5.0),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: valueOrDefault<Color>(
                    widget!.buttonColor,
                    Colors.white,
                  ),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 4.0,
                      color: Color(0x33000000),
                      offset: Offset(
                        2.0,
                        2.0,
                      ),
                    )
                  ],
                  borderRadius: BorderRadius.circular(50.0),
                ),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 8.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (widget!.icon != null)
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 5.0, 0.0),
                          child: widget!.icon!,
                        ),
                      AutoSizeText(
                        valueOrDefault<String>(
                          widget!.buttonLabel,
                          'Add Exercise Here',
                        ),
                        minFontSize: 10.0,
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: valueOrDefault<Color>(
                                widget!.labelColor,
                                FlutterFlowTheme.of(context).textPrimary,
                              ),
                              fontSize: valueOrDefault<double>(
                                widget!.labelFontSize,
                                16.0,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.normal,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if ((widget!.buttonGradient1 != null) &&
                (widget!.buttonGradient2 != null))
              Padding(
                padding: EdgeInsets.all(5.0),
                child: Container(
                  width: double.infinity,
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
                          widget!.buttonGradient1,
                          FlutterFlowTheme.of(context).buttonPrimaryDefault2,
                        ),
                        valueOrDefault<Color>(
                          widget!.buttonGradient2,
                          FlutterFlowTheme.of(context).buttonPrimary2,
                        )
                      ],
                      stops: [0.0, 1.0],
                      begin: AlignmentDirectional(0.0, -1.0),
                      end: AlignmentDirectional(0, 1.0),
                    ),
                    borderRadius: BorderRadius.circular(50.0),
                  ),
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 8.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (widget!.icon != null)
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 5.0, 0.0),
                            child: widget!.icon!,
                          ),
                        AutoSizeText(
                          valueOrDefault<String>(
                            widget!.buttonLabel,
                            'Add Exercise Here',
                          ),
                          minFontSize: 10.0,
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: valueOrDefault<Color>(
                                      widget!.labelColor,
                                      Colors.white,
                                    ),
                                    fontSize: valueOrDefault<double>(
                                      widget!.labelFontSize,
                                      16.0,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                        ),
                      ],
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
