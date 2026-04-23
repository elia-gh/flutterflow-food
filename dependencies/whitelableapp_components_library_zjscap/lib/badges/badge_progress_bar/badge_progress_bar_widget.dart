import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'badge_progress_bar_model.dart';
export 'badge_progress_bar_model.dart';

class BadgeProgressBarWidget extends StatefulWidget {
  const BadgeProgressBarWidget({
    super.key,
    this.progress,
    this.value,
    required this.barColor,
    bool? progressBarTextVisible,
    this.width,
  }) : this.progressBarTextVisible = progressBarTextVisible ?? true;

  final double? progress;
  final String? value;
  final Color? barColor;
  final bool progressBarTextVisible;
  final double? width;

  @override
  State<BadgeProgressBarWidget> createState() => _BadgeProgressBarWidgetState();
}

class _BadgeProgressBarWidgetState extends State<BadgeProgressBarWidget> {
  late BadgeProgressBarModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BadgeProgressBarModel());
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
      child: Stack(
        alignment: AlignmentDirectional(-1.0, 0.0),
        children: [
          LinearPercentIndicator(
            percent: (widget!.progress!) / 100,
            lineHeight: 20.0,
            animation: true,
            animateFromLastPercent: true,
            progressColor: valueOrDefault<Color>(
              widget!.barColor,
              FlutterFlowTheme.of(context).colorsBlue,
            ),
            backgroundColor: FlutterFlowTheme.of(context).progressBarNotActive,
            barRadius: Radius.circular(100.0),
            padding: EdgeInsets.zero,
          ),
          if (widget!.progressBarTextVisible)
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 0.0, 0.0),
              child: Text(
                valueOrDefault<String>(
                  widget!.value,
                  'Default',
                ),
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                      fontSize: 12.0,
                      letterSpacing: 0.0,
                    ),
              ),
            ),
        ],
      ),
    );
  }
}
