import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'food_text_card_model.dart';
export 'food_text_card_model.dart';

class FoodTextCardWidget extends StatefulWidget {
  const FoodTextCardWidget({
    super.key,
    double? borderRadius,
    this.label,
    this.sublabel,
    Color? labelcolor,
    Color? sublabelcolor,
    Color? containerbgcolorleft,
    double? innerPadding,
    this.innerBorderRadius,
    bool? hideLabel,
    this.containerbgcolorright,
    this.containerBorderColor,
  })  : this.borderRadius = borderRadius ?? 18.0,
        this.labelcolor = labelcolor ?? const Color(0xFF182248),
        this.sublabelcolor = sublabelcolor ?? const Color(0xFF607495),
        this.containerbgcolorleft = containerbgcolorleft ?? Colors.white,
        this.innerPadding = innerPadding ?? 8.0,
        this.hideLabel = hideLabel ?? true;

  final double borderRadius;
  final String? label;
  final String? sublabel;
  final Color labelcolor;
  final Color sublabelcolor;
  final Color containerbgcolorleft;
  final double innerPadding;
  final double? innerBorderRadius;
  final bool hideLabel;
  final Color? containerbgcolorright;
  final Color? containerBorderColor;

  @override
  State<FoodTextCardWidget> createState() => _FoodTextCardWidgetState();
}

class _FoodTextCardWidgetState extends State<FoodTextCardWidget> {
  late FoodTextCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodTextCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).bGSubcardPrimary,
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.borderRadius,
          18.0,
        )),
        shape: BoxShape.rectangle,
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.containerBorderColor,
            FlutterFlowTheme.of(context).strokePrimary,
          ),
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
              12.0,
            )),
            border: Border.all(
              color: FlutterFlowTheme.of(context).strokePrimary,
              width: 2.0,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!valueOrDefault<bool>(
                  widget!.hideLabel,
                  true,
                ))
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 4.0, 0.0, 4.0),
                    child: Text(
                      valueOrDefault<String>(
                        widget!.label,
                        'NOTE(S)',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: valueOrDefault<Color>(
                              widget!.labelcolor,
                              FlutterFlowTheme.of(context).textPrimary,
                            ),
                            fontSize: 14.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.normal,
                          ),
                    ),
                  ),
                Text(
                  valueOrDefault<String>(
                    widget!.sublabel,
                    'Have fun trying different nuts and dry fruit to change the flavour :)',
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        color: valueOrDefault<Color>(
                          widget!.sublabelcolor,
                          FlutterFlowTheme.of(context).secondaryText,
                        ),
                        fontSize: 14.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.normal,
                      ),
                ),
              ].divide(SizedBox(height: 12.0)),
            ),
          ),
        ),
      ),
    );
  }
}
