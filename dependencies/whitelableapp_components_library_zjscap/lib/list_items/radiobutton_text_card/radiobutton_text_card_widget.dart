import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'radiobutton_text_card_model.dart';
export 'radiobutton_text_card_model.dart';

class RadiobuttonTextCardWidget extends StatefulWidget {
  const RadiobuttonTextCardWidget({
    super.key,
    this.containerBg,
    this.containerRadius,
    this.containerBorderColor,
    this.cardColor1,
    this.cardColor2,
    this.cardRadius,
    this.innerPadding,
    this.cardBorderColor,
    this.contentPadding,
    this.mainText,
    this.mainTextSize,
    this.mainTextColor,
    this.subtext,
    this.subtextSize,
    this.subtextColor,
    this.radioButtonColor,
    this.radioButtonColorInactive,
    this.iconDiameter,
    this.isActive,
  });

  final Color? containerBg;
  final double? containerRadius;
  final Color? containerBorderColor;
  final Color? cardColor1;
  final Color? cardColor2;
  final double? cardRadius;
  final double? innerPadding;
  final Color? cardBorderColor;
  final double? contentPadding;
  final String? mainText;
  final double? mainTextSize;
  final Color? mainTextColor;
  final String? subtext;
  final double? subtextSize;
  final Color? subtextColor;
  final Color? radioButtonColor;
  final Color? radioButtonColorInactive;
  final double? iconDiameter;
  final bool? isActive;

  @override
  State<RadiobuttonTextCardWidget> createState() =>
      _RadiobuttonTextCardWidgetState();
}

class _RadiobuttonTextCardWidgetState extends State<RadiobuttonTextCardWidget> {
  late RadiobuttonTextCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RadiobuttonTextCardModel());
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
        color: valueOrDefault<Color>(
          widget!.containerBg,
          FlutterFlowTheme.of(context).bGSubcardPrimary,
        ),
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.containerRadius,
          18.0,
        )),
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
          8.0,
        )),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                valueOrDefault<Color>(
                  widget!.cardColor1,
                  FlutterFlowTheme.of(context).bGCardPrimary1,
                ),
                valueOrDefault<Color>(
                  widget!.cardColor2,
                  FlutterFlowTheme.of(context).bGCardPrimary2,
                )
              ],
              stops: [0.0, 1.0],
              begin: AlignmentDirectional(-1.0, 0.0),
              end: AlignmentDirectional(1.0, 0),
            ),
            borderRadius: BorderRadius.circular(valueOrDefault<double>(
              widget!.cardRadius,
              12.0,
            )),
            border: Border.all(
              color: valueOrDefault<Color>(
                widget!.cardBorderColor,
                FlutterFlowTheme.of(context).strokePrimary,
              ),
              width: 2.0,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(valueOrDefault<double>(
              widget!.contentPadding,
              16.0,
            )),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Builder(
                        builder: (context) {
                          if (widget!.isActive ?? false) {
                            return Container(
                              width: 20.0,
                              height: 20.0,
                              decoration: BoxDecoration(
                                color: Colors.transparent,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: FlutterFlowTheme.of(context)
                                      .buttonPrimary1,
                                  width: 1.0,
                                ),
                              ),
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: Padding(
                                padding: EdgeInsets.all(1.0),
                                child: Container(
                                  width: 12.0,
                                  height: 12.0,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        FlutterFlowTheme.of(context)
                                            .buttonPrimary1,
                                        FlutterFlowTheme.of(context)
                                            .buttonPrimary2
                                      ],
                                      stops: [0.0, 1.0],
                                      begin: AlignmentDirectional(0.0, -1.0),
                                      end: AlignmentDirectional(0, 1.0),
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            );
                          } else {
                            return Container(
                              width: 20.0,
                              height: 20.0,
                              decoration: BoxDecoration(
                                color: Colors.transparent,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: FlutterFlowTheme.of(context)
                                      .checkboxStroke,
                                  width: 1.0,
                                ),
                              ),
                              alignment: AlignmentDirectional(0.0, 0.0),
                            );
                          }
                        },
                      ),
                      Flexible(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Flexible(
                              child: Text(
                                valueOrDefault<String>(
                                  widget!.mainText,
                                  'Text',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: valueOrDefault<Color>(
                                        widget!.mainTextColor,
                                        FlutterFlowTheme.of(context)
                                            .primaryText,
                                      ),
                                      fontSize: valueOrDefault<double>(
                                        widget!.mainTextSize,
                                        16.0,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                            ),
                            Flexible(
                              child: Text(
                                valueOrDefault<String>(
                                  widget!.subtext,
                                  'Subtext',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: valueOrDefault<Color>(
                                        widget!.subtextColor,
                                        FlutterFlowTheme.of(context)
                                            .secondaryText,
                                      ),
                                      fontSize: valueOrDefault<double>(
                                        widget!.subtextSize,
                                        14.0,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                            ),
                          ].divide(SizedBox(height: 1.0)),
                        ),
                      ),
                    ].divide(SizedBox(width: 12.0)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
