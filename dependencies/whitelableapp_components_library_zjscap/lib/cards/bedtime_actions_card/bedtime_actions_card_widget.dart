import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'bedtime_actions_card_model.dart';
export 'bedtime_actions_card_model.dart';

class BedtimeActionsCardWidget extends StatefulWidget {
  const BedtimeActionsCardWidget({
    super.key,
    this.bgColor1,
    this.bgColor2,
    this.bgBorderRadius,
    this.leftIcon,
    this.borderWidth,
    this.borderColor,
    this.title,
    this.titleSize,
    this.titleColor,
    this.subtext1,
    this.subtext2,
    this.iconSubtext,
    this.subtextSize,
    this.subtextColor,
  });

  final Color? bgColor1;
  final Color? bgColor2;
  final double? bgBorderRadius;
  final Widget? leftIcon;
  final double? borderWidth;
  final Color? borderColor;
  final String? title;
  final double? titleSize;
  final Color? titleColor;
  final String? subtext1;
  final String? subtext2;
  final Widget? iconSubtext;
  final double? subtextSize;
  final Color? subtextColor;

  @override
  State<BedtimeActionsCardWidget> createState() =>
      _BedtimeActionsCardWidgetState();
}

class _BedtimeActionsCardWidgetState extends State<BedtimeActionsCardWidget> {
  late BedtimeActionsCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BedtimeActionsCardModel());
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
              widget!.bgColor1,
              FlutterFlowTheme.of(context).bGCardPrimary1,
            ),
            valueOrDefault<Color>(
              widget!.bgColor2,
              FlutterFlowTheme.of(context).bGCardPrimary2,
            )
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.bgBorderRadius,
          12.0,
        )),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.borderColor,
            FlutterFlowTheme.of(context).strokePrimary,
          ),
          width: valueOrDefault<double>(
            widget!.borderWidth,
            2.0,
          ),
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(8.0, 8.0, 12.0, 8.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            widget!.leftIcon!,
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Gentle stretching or yoga ',
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        letterSpacing: 0.0,
                      ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Text(
                      valueOrDefault<String>(
                        widget!.subtext1,
                        '5 min',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: valueOrDefault<Color>(
                              widget!.subtextColor,
                              FlutterFlowTheme.of(context).secondaryText,
                            ),
                            fontSize: valueOrDefault<double>(
                              widget!.subtextSize,
                              12.0,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.normal,
                          ),
                    ),
                    Container(
                      width: 1.0,
                      height: 8.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).strokeSecondary,
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 0.0,
                            color: Color(0xCC000000),
                            offset: Offset(
                              1.0,
                              0.0,
                            ),
                          )
                        ],
                      ),
                    ),
                    widget!.iconSubtext!,
                    Text(
                      valueOrDefault<String>(
                        widget!.subtext2,
                        'Calming the body',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: valueOrDefault<Color>(
                              widget!.subtextColor,
                              FlutterFlowTheme.of(context).secondaryText,
                            ),
                            fontSize: valueOrDefault<double>(
                              widget!.subtextSize,
                              12.0,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.normal,
                          ),
                    ),
                  ].divide(SizedBox(width: 4.0)),
                ),
              ].divide(SizedBox(height: 2.0)),
            ),
          ].divide(SizedBox(width: 6.0)),
        ),
      ),
    );
  }
}
