import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'circle_badge_percentage_model.dart';
export 'circle_badge_percentage_model.dart';

class CircleBadgePercentageWidget extends StatefulWidget {
  const CircleBadgePercentageWidget({
    super.key,
    this.progress,
    this.value,
    this.type,
    bool? showLabel,
  }) : this.showLabel = showLabel ?? true;

  final double? progress;
  final String? value;
  final String? type;
  final bool showLabel;

  @override
  State<CircleBadgePercentageWidget> createState() =>
      _CircleBadgePercentageWidgetState();
}

class _CircleBadgePercentageWidgetState
    extends State<CircleBadgePercentageWidget> {
  late CircleBadgePercentageModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CircleBadgePercentageModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        if (widget!.type == 'medium') {
          return CircularPercentIndicator(
            percent: (widget!.progress!) / 100,
            radius: 18.0,
            lineWidth: 4.0,
            animation: true,
            animateFromLastPercent: true,
            progressColor: () {
              if (widget!.value == 'Excellent') {
                return FlutterFlowTheme.of(context).badgeGreen;
              } else if ((widget!.value == 'Sometimes') ||
                  (widget!.value == 'Poor')) {
                return FlutterFlowTheme.of(context).warningText;
              } else if ((widget!.value == 'Avoid') ||
                  (widget!.value == 'Strongly avoid') ||
                  (widget!.value == 'Always avoid')) {
                return FlutterFlowTheme.of(context).errorText;
              } else {
                return FlutterFlowTheme.of(context).badgeGreen;
              }
            }(),
            backgroundColor: FlutterFlowTheme.of(context).iconButtonOutline,
            center: Text(
              widget!.showLabel == true
                  ? '${widget!.progress?.toString()}%'
                  : '',
              textAlign: TextAlign.center,
              style: FlutterFlowTheme.of(context).headlineSmall.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    fontSize: 6.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          );
        } else if (widget!.type == 'large') {
          return CircularPercentIndicator(
            percent: (widget!.progress!) / 100,
            radius: 20.0,
            lineWidth: 3.0,
            animation: true,
            animateFromLastPercent: true,
            progressColor: () {
              if (widget!.value == 'Excellent') {
                return FlutterFlowTheme.of(context).badgeGreen;
              } else if ((widget!.value == 'Sometimes') ||
                  (widget!.value == 'Poor')) {
                return FlutterFlowTheme.of(context).warningText;
              } else if ((widget!.value == 'Strongly avoid') ||
                  (widget!.value == 'Always avoid') ||
                  (widget!.value == 'Avoid')) {
                return FlutterFlowTheme.of(context).errorText;
              } else {
                return FlutterFlowTheme.of(context).badgeGreen;
              }
            }(),
            backgroundColor: FlutterFlowTheme.of(context).iconButtonOutline,
            center: Text(
              widget!.showLabel == true
                  ? '${widget!.progress?.toString()}%'
                  : '',
              textAlign: TextAlign.center,
              style: FlutterFlowTheme.of(context).headlineSmall.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    fontSize: 14.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          );
        } else {
          return CircularPercentIndicator(
            percent: (widget!.progress!) / 100,
            radius: 12.0,
            lineWidth: 2.0,
            animation: true,
            animateFromLastPercent: true,
            progressColor: () {
              if (widget!.value == 'Excellent') {
                return FlutterFlowTheme.of(context).badgeGreen;
              } else if ((widget!.value == 'Sometimes') ||
                  (widget!.value == 'Poor')) {
                return FlutterFlowTheme.of(context).warningText;
              } else if ((widget!.value == 'Strongly avoid') ||
                  (widget!.value == 'Always avoid') ||
                  (widget!.value == 'Avoid')) {
                return FlutterFlowTheme.of(context).errorText;
              } else {
                return FlutterFlowTheme.of(context).badgeGreen;
              }
            }(),
            backgroundColor: FlutterFlowTheme.of(context).iconButtonOutline,
            center: Text(
              '${formatNumber(
                widget!.progress,
                formatType: FormatType.custom,
                format: '#',
                locale: '',
              )}%',
              textAlign: TextAlign.center,
              style: FlutterFlowTheme.of(context).headlineSmall.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    fontSize: 6.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          );
        }
      },
    );
  }
}
