import '/components/progress_bar/progress_bar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'macro_stats_card_model.dart';
export 'macro_stats_card_model.dart';

class MacroStatsCardWidget extends StatefulWidget {
  const MacroStatsCardWidget({super.key});

  @override
  State<MacroStatsCardWidget> createState() => _MacroStatsCardWidgetState();
}

class _MacroStatsCardWidgetState extends State<MacroStatsCardWidget> {
  late MacroStatsCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MacroStatsCardModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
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
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          wrapWithModel(
            model: _model.progressBarModel1,
            updateCallback: () => safeSetState(() {}),
            child: ProgressBarWidget(
              title: 'Fats',
              total: 72,
              progress: 39,
              color: FlutterFlowTheme.of(context).gradientAI100,
              lightColor: FlutterFlowTheme.of(context).linearGradient0,
            ),
          ),
          Divider(
            height: 1.0,
            thickness: 1.0,
            color: FlutterFlowTheme.of(context).strokeTertiary,
          ),
          wrapWithModel(
            model: _model.progressBarModel2,
            updateCallback: () => safeSetState(() {}),
            child: ProgressBarWidget(
              title: 'Carbs',
              total: 72,
              progress: 27,
              color: FlutterFlowTheme.of(context).graphsPurple100,
              lightColor: FlutterFlowTheme.of(context).graphsPurple0,
            ),
          ),
          Divider(
            height: 1.0,
            thickness: 1.0,
            color: FlutterFlowTheme.of(context).strokeTertiary,
          ),
          wrapWithModel(
            model: _model.progressBarModel3,
            updateCallback: () => safeSetState(() {}),
            child: ProgressBarWidget(
              title: 'Protein',
              total: 162,
              progress: 63,
              color: FlutterFlowTheme.of(context).graphDarkBlue100,
              lightColor: FlutterFlowTheme.of(context).graphDarkBlue0,
            ),
          ),
        ].divide(SizedBox(height: 8.0)),
      ),
    );
  }
}
