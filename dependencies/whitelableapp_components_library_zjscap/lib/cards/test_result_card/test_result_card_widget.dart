import '/buttons/button_round/secondary_button_round/secondary_button_round_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'test_result_card_model.dart';
export 'test_result_card_model.dart';

class TestResultCardWidget extends StatefulWidget {
  const TestResultCardWidget({
    super.key,
    double? borderRadius,
    this.label,
    Color? labelcolor,
    Color? containerbgcolorleft,
    Color? containerbordercolor,
    double? innerPadding,
    this.innerBorderRadius,
    bool? hideLabel,
    this.containerbgcolorright,
    this.imageURL,
    this.date,
    this.onTap,
    this.icon,
  })  : this.borderRadius = borderRadius ?? 18.0,
        this.labelcolor = labelcolor ?? const Color(0xFF182248),
        this.containerbgcolorleft = containerbgcolorleft ?? Colors.white,
        this.containerbordercolor =
            containerbordercolor ?? const Color(0x4DFFFFFF),
        this.innerPadding = innerPadding ?? 8.0,
        this.hideLabel = hideLabel ?? true;

  final double borderRadius;
  final String? label;
  final Color labelcolor;
  final Color containerbgcolorleft;
  final Color containerbordercolor;
  final double innerPadding;
  final double? innerBorderRadius;
  final bool hideLabel;
  final Color? containerbgcolorright;
  final String? imageURL;
  final String? date;
  final Future Function()? onTap;
  final Widget? icon;

  @override
  State<TestResultCardWidget> createState() => _TestResultCardWidgetState();
}

class _TestResultCardWidgetState extends State<TestResultCardWidget> {
  late TestResultCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TestResultCardModel());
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
        await widget.onTap?.call();
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(valueOrDefault<double>(
            widget!.borderRadius,
            16.0,
          )),
          shape: BoxShape.rectangle,
          border: Border.all(
            color: Colors.transparent,
            width: 2.0,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(valueOrDefault<double>(
            widget!.innerPadding,
            6.0,
          )),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  valueOrDefault<Color>(
                    widget!.containerbgcolorleft,
                    FlutterFlowTheme.of(context).bGCardPrimary1,
                  ),
                  valueOrDefault<Color>(
                    widget!.containerbgcolorright,
                    FlutterFlowTheme.of(context).bGCardPrimary2,
                  )
                ],
                stops: [0.0, 1.0],
                begin: AlignmentDirectional(-1.0, 0.0),
                end: AlignmentDirectional(1.0, 0),
              ),
              borderRadius: BorderRadius.circular(valueOrDefault<double>(
                widget!.innerBorderRadius,
                16.0,
              )),
              border: Border.all(
                color: FlutterFlowTheme.of(context).strokePrimary,
                width: 2.0,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 14.0, 0.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Container(
                        width: 44.0,
                        height: 44.0,
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).strokeTertiary,
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(1.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: Image.network(
                              valueOrDefault<String>(
                                widget!.imageURL,
                                'https://www.pdffiller.com/preview/38/796/38796398.png',
                              ),
                              width: 200.0,
                              height: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!valueOrDefault<bool>(
                          widget!.hideLabel,
                          true,
                        ))
                          Text(
                            valueOrDefault<String>(
                              widget!.label,
                              'CPET RESULT',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  font: GoogleFonts.montserrat(
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  color:
                                      FlutterFlowTheme.of(context).textPrimary,
                                  letterSpacing: 0.02,
                                  fontWeight: FontWeight.w500,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                  lineHeight: 1.2,
                                ),
                          ),
                        Text(
                          valueOrDefault<String>(
                            widget!.date,
                            '16 of March, 2025',
                          ),
                          style:
                              FlutterFlowTheme.of(context).labelMedium.override(
                                    font: GoogleFonts.montserrat(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.02,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                    lineHeight: 1.4,
                                  ),
                        ),
                      ].divide(SizedBox(height: 4.0)),
                    ),
                  ),
                  wrapWithModel(
                    model: _model.secondaryButtonRoundModel,
                    updateCallback: () => safeSetState(() {}),
                    child: SecondaryButtonRoundWidget(
                      buttonWidth: 44.0,
                      buttonHeight: 44.0,
                      isDisabled: false,
                      buttonBorderColor:
                          FlutterFlowTheme.of(context).iconButtonOutline,
                      icon: widget!.icon!,
                      innerCircleColor:
                          FlutterFlowTheme.of(context).buttonSecondary,
                      padding: 6.0,
                      innerCircleBorderColor:
                          FlutterFlowTheme.of(context).buttonSecondary,
                      innerCircleShadow: Color(0x053A0C38),
                      onTap: () async {},
                    ),
                  ),
                ].divide(SizedBox(width: 12.0)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
