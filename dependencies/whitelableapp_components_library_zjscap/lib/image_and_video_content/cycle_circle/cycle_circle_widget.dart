import '/badges/dynamic_badge/dynamic_badge_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'cycle_circle_model.dart';
export 'cycle_circle_model.dart';

class CycleCircleWidget extends StatefulWidget {
  const CycleCircleWidget({
    super.key,
    this.circleDiameter,
    this.bgColor,
    this.cycleList,
    this.label,
    this.labelSize,
    this.labelColor,
    this.mainText,
    this.mainTextSize,
    this.mainTextColor,
    this.buttonText,
    this.buttonTextSize,
    this.buttonTextColor,
    this.buttonBgColor1,
    this.buttonBgColor2,
    this.action,
    this.bgColor2,
    this.lightModeDot,
    this.darkModeDot,
  });

  final double? circleDiameter;
  final Color? bgColor;
  final List<String>? cycleList;
  final String? label;
  final double? labelSize;
  final Color? labelColor;
  final String? mainText;
  final double? mainTextSize;
  final Color? mainTextColor;
  final String? buttonText;
  final double? buttonTextSize;
  final Color? buttonTextColor;
  final Color? buttonBgColor1;
  final Color? buttonBgColor2;
  final Future Function()? action;
  final Color? bgColor2;
  final Color? lightModeDot;
  final Color? darkModeDot;

  @override
  State<CycleCircleWidget> createState() => _CycleCircleWidgetState();
}

class _CycleCircleWidgetState extends State<CycleCircleWidget> {
  late CycleCircleModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CycleCircleModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget!.circleDiameter,
      height: widget!.circleDiameter,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            valueOrDefault<Color>(
              widget!.bgColor,
              FlutterFlowTheme.of(context).bGCardPrimary1,
            ),
            valueOrDefault<Color>(
              widget!.bgColor2,
              FlutterFlowTheme.of(context).bGCardPrimary2,
            )
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, -0.34),
          end: AlignmentDirectional(1.0, 0.34),
        ),
        shape: BoxShape.circle,
      ),
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Stack(
        alignment: AlignmentDirectional(0.0, 0.0),
        children: [
          Padding(
            padding: EdgeInsets.all(4.0),
            child: Container(
              width: 300.0,
              height: 300.0,
              child: custom_widgets.CycleDotCircle(
                width: 300.0,
                height: 300.0,
                dayTypes: widget!.cycleList!,
                lightModeColor: widget!.lightModeDot!,
                darkModeColor: widget!.darkModeDot!,
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Column(
                mainAxisSize: MainAxisSize.max,
                children: [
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
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  Text(
                    valueOrDefault<String>(
                      widget!.mainText,
                      'Day',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: widget!.mainTextColor,
                          fontSize: valueOrDefault<double>(
                            widget!.mainTextSize,
                            32.0,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ].divide(SizedBox(height: 4.0)),
              ),
              InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  await widget.action?.call();
                },
                child: wrapWithModel(
                  model: _model.dynamicBadgeModel,
                  updateCallback: () => safeSetState(() {}),
                  child: DynamicBadgeWidget(
                    fontcolor: FlutterFlowTheme.of(context).secondaryBackground,
                    fontsize: widget!.buttonTextSize,
                    label: widget!.buttonText,
                    bgColor1: widget!.buttonBgColor1,
                    bgColor2: widget!.buttonBgColor2,
                    borderRadius: 100.0,
                    gradientAngleDegrees: 270.0,
                    xPadding: 8.0,
                    yPadding: 2.0,
                  ),
                ),
              ),
            ].divide(SizedBox(height: 12.0)),
          ),
        ],
      ),
    );
  }
}
