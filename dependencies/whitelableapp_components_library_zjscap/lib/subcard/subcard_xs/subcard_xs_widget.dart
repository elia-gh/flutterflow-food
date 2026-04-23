import '/badges/dot_badge_dynamic_color/dot_badge_dynamic_color_widget.dart';
import '/buttons/button_round/tertiary_button_round/tertiary_button_round_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'subcard_xs_model.dart';
export 'subcard_xs_model.dart';

class SubcardXsWidget extends StatefulWidget {
  const SubcardXsWidget({
    super.key,
    required this.subcardLabel,
    String? buttonText,
    this.action,
    this.badgeColor,
    this.badgeTextColor,
  }) : this.buttonText = buttonText ?? 'Default';

  final String? subcardLabel;
  final String buttonText;
  final Future Function()? action;
  final Color? badgeColor;
  final Color? badgeTextColor;

  @override
  State<SubcardXsWidget> createState() => _SubcardXsWidgetState();
}

class _SubcardXsWidgetState extends State<SubcardXsWidget> {
  late SubcardXsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SubcardXsModel());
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
        await widget.action?.call();
      },
      child: Container(
        width: MediaQuery.sizeOf(context).width * 1.0,
        height: 63.0,
        decoration: BoxDecoration(
          color: Color(0x33FFFFFF),
          boxShadow: [
            BoxShadow(
              blurRadius: 4.0,
              color: Color(0x08000000),
              offset: Offset(
                0.0,
                2.0,
              ),
            )
          ],
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(12.0),
            bottomRight: Radius.circular(12.0),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: 29.0,
              decoration: BoxDecoration(),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 0.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    wrapWithModel(
                      model: _model.dotBadgeDynamicColorModel,
                      updateCallback: () => safeSetState(() {}),
                      child: DotBadgeDynamicColorWidget(
                        text: valueOrDefault<String>(
                          widget!.buttonText,
                          'Button Text',
                        ),
                        buttonColor: valueOrDefault<Color>(
                          widget!.badgeColor,
                          FlutterFlowTheme.of(context).buttonPrimary1,
                        ),
                        textColor: valueOrDefault<Color>(
                          widget!.badgeTextColor,
                          FlutterFlowTheme.of(context).secondaryBackground,
                        ),
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.0, 0.0),
                      child: Text(
                        valueOrDefault<String>(
                          widget!.subcardLabel,
                          'subcardLabel',
                        ),
                        style:
                            FlutterFlowTheme.of(context).labelMedium.override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  letterSpacing: 0.0,
                                ),
                      ),
                    ),
                  ].divide(SizedBox(width: 16.0)),
                ),
              ),
            ),
            Container(
              height: 29.0,
              decoration: BoxDecoration(),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 16.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Align(
                      alignment: AlignmentDirectional(-1.0, 0.0),
                      child: wrapWithModel(
                        model: _model.tertiaryButtonRoundModel,
                        updateCallback: () => safeSetState(() {}),
                        child: TertiaryButtonRoundWidget(
                          buttonWidth: 24.0,
                          buttonHeight: 24.0,
                          isDisabled: false,
                          icon: Icon(
                            Icons.chevron_right,
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            size: 16.0,
                          ),
                          onTap: () async {
                            await widget.action?.call();
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
