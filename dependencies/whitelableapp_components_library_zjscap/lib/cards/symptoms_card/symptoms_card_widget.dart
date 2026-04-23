import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'symptoms_card_model.dart';
export 'symptoms_card_model.dart';

class SymptomsCardWidget extends StatefulWidget {
  const SymptomsCardWidget({
    super.key,
    this.borderColor,
    this.borderRadius,
    this.icon,
    this.label,
    this.labelSize,
    this.labelColor,
    this.days,
    this.daysTextColor,
    this.daysTextSize,
    this.daysSubtext,
    this.daysSubtextSize,
    this.daysSubtextColor,
    this.width,
    this.height,
    bool? noDaysText,
    this.bgColor1,
    this.bgColor2,
  }) : this.noDaysText = noDaysText ?? false;

  final Color? borderColor;
  final double? borderRadius;
  final Widget? icon;
  final String? label;
  final double? labelSize;
  final Color? labelColor;
  final String? days;
  final Color? daysTextColor;
  final double? daysTextSize;
  final String? daysSubtext;
  final double? daysSubtextSize;
  final Color? daysSubtextColor;
  final double? width;
  final double? height;
  final bool noDaysText;
  final Color? bgColor1;
  final Color? bgColor2;

  @override
  State<SymptomsCardWidget> createState() => _SymptomsCardWidgetState();
}

class _SymptomsCardWidgetState extends State<SymptomsCardWidget> {
  late SymptomsCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SymptomsCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget!.width,
      height: widget!.height,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: 14.0,
            color: Color(0x05000005),
            offset: Offset(
              0.0,
              4.0,
            ),
          )
        ],
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).cardGradient1,
            FlutterFlowTheme.of(context).cardGradient2
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(0.0, -1.0),
          end: AlignmentDirectional(0, 1.0),
        ),
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.borderRadius,
          0.0,
        )),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.borderColor,
            FlutterFlowTheme.of(context).strokeButtonSecondary,
          ),
          width: 1.0,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 8.0, 16.0, 8.0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 34.0,
                  height: 34.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: FlutterFlowTheme.of(context).strokeButtonSecondary,
                      width: 1.0,
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(5.0),
                    child: Container(
                      width: 24.0,
                      height: 24.0,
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
                        gradient: LinearGradient(
                          colors: [
                            FlutterFlowTheme.of(context).bGPopupGradientTop,
                            FlutterFlowTheme.of(context).bGPopupGradientBottom
                          ],
                          stops: [0.0, 1.0],
                          begin: AlignmentDirectional(0.0, -1.0),
                          end: AlignmentDirectional(0, 1.0),
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: widget!.icon!,
                    ),
                  ),
                ),
                Text(
                  valueOrDefault<String>(
                    widget!.label,
                    'Label',
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        color: widget!.labelColor,
                        fontSize: widget!.labelSize,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.normal,
                      ),
                ),
              ].divide(SizedBox(width: 8.0)),
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 12.0, 16.0, 12.0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (!widget!.noDaysText)
                  Text(
                    valueOrDefault<String>(
                      widget!.days,
                      '0',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: widget!.daysTextColor,
                          fontSize: widget!.daysTextSize,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                Flexible(
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 6.0),
                    child: Text(
                      valueOrDefault<String>(
                        widget!.daysSubtext,
                        'DAYS',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: widget!.daysSubtextColor,
                            fontSize: widget!.daysSubtextSize,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.normal,
                          ),
                    ),
                  ),
                ),
              ].divide(SizedBox(width: 4.0)),
            ),
          ),
        ],
      ),
    );
  }
}
