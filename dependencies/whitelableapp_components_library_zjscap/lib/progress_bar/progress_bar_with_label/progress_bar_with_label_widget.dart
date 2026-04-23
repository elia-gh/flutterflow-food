import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'progress_bar_with_label_model.dart';
export 'progress_bar_with_label_model.dart';

class ProgressBarWithLabelWidget extends StatefulWidget {
  const ProgressBarWithLabelWidget({
    super.key,
    this.labelFontSize,
    this.labelFontColor,
    this.barColor,
    this.bgColor,
    this.progress,
  });

  final double? labelFontSize;
  final Color? labelFontColor;
  final Color? barColor;
  final Color? bgColor;
  final double? progress;

  @override
  State<ProgressBarWithLabelWidget> createState() =>
      _ProgressBarWithLabelWidgetState();
}

class _ProgressBarWithLabelWidgetState
    extends State<ProgressBarWithLabelWidget> {
  late ProgressBarWithLabelModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProgressBarWithLabelModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              LinearPercentIndicator(
                percent: (widget!.progress!) / 100,
                width: MediaQuery.sizeOf(context).width * 0.9,
                lineHeight: 12.0,
                animation: true,
                animateFromLastPercent: true,
                progressColor: widget!.barColor,
                backgroundColor: widget!.bgColor,
                barRadius: Radius.circular(100.0),
                padding: EdgeInsets.zero,
              ),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                '${widget!.progress?.toString()}% Complete',
                textAlign: TextAlign.start,
                style: FlutterFlowTheme.of(context).labelMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: widget!.labelFontColor,
                      fontSize: widget!.labelFontSize,
                      letterSpacing: 0.0,
                    ),
              ),
            ],
          ),
        ].divide(SizedBox(height: 10.0)),
      ),
    );
  }
}
