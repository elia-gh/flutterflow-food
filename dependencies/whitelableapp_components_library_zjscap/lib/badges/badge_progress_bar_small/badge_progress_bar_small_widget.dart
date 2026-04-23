import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'badge_progress_bar_small_model.dart';
export 'badge_progress_bar_small_model.dart';

class BadgeProgressBarSmallWidget extends StatefulWidget {
  const BadgeProgressBarSmallWidget({
    super.key,
    this.progress,
    this.value,
    required this.barColor,
    required this.bgColor,
  });

  final double? progress;
  final String? value;
  final Color? barColor;
  final Color? bgColor;

  @override
  State<BadgeProgressBarSmallWidget> createState() =>
      _BadgeProgressBarSmallWidgetState();
}

class _BadgeProgressBarSmallWidgetState
    extends State<BadgeProgressBarSmallWidget> {
  late BadgeProgressBarSmallModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BadgeProgressBarSmallModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80.0,
      decoration: BoxDecoration(),
      child: LinearPercentIndicator(
        percent: (widget!.progress!) / 100,
        width: 80.0,
        lineHeight: 20.0,
        animation: true,
        animateFromLastPercent: true,
        progressColor: widget!.barColor,
        backgroundColor: widget!.bgColor,
        center: Text(
          widget!.value!,
          textAlign: TextAlign.start,
          style: FlutterFlowTheme.of(context).headlineSmall.override(
            fontFamily: 'SF Pro Display',
            package: 'whitelableapp_components_library_zjscap',
            color: FlutterFlowTheme.of(context).secondaryBackground,
            fontSize: 12.0,
            letterSpacing: 0.0,
            fontWeight: FontWeight.normal,
            shadows: [
              Shadow(
                color: Color(0x346C85A4),
                offset: Offset(2.0, 2.0),
                blurRadius: 2.0,
              )
            ],
          ),
        ),
        barRadius: Radius.circular(100.0),
        padding: EdgeInsets.zero,
      ),
    );
  }
}
