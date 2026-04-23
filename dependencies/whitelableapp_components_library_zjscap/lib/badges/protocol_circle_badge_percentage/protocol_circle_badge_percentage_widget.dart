import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'protocol_circle_badge_percentage_model.dart';
export 'protocol_circle_badge_percentage_model.dart';

class ProtocolCircleBadgePercentageWidget extends StatefulWidget {
  const ProtocolCircleBadgePercentageWidget({
    super.key,
    this.progress,
    this.value,
    bool? showLabel,
  }) : this.showLabel = showLabel ?? true;

  final double? progress;
  final String? value;
  final bool showLabel;

  @override
  State<ProtocolCircleBadgePercentageWidget> createState() =>
      _ProtocolCircleBadgePercentageWidgetState();
}

class _ProtocolCircleBadgePercentageWidgetState
    extends State<ProtocolCircleBadgePercentageWidget> {
  late ProtocolCircleBadgePercentageModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProtocolCircleBadgePercentageModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CircularPercentIndicator(
      percent: (widget!.progress!) / 100,
      radius: 27.0,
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
        widget!.showLabel == true ? '${widget!.progress?.toString()}%' : '',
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
}
