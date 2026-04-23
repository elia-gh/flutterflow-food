import '/badges/circle_badge_percentage/circle_badge_percentage_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'goals_list_item_model.dart';
export 'goals_list_item_model.dart';

class GoalsListItemWidget extends StatefulWidget {
  const GoalsListItemWidget({
    super.key,
    this.label,
    this.goalName,
    this.lastUpdatedDate,
    this.percentageValue,
  });

  final String? label;
  final String? goalName;
  final DateTime? lastUpdatedDate;
  final double? percentageValue;

  @override
  State<GoalsListItemWidget> createState() => _GoalsListItemWidgetState();
}

class _GoalsListItemWidgetState extends State<GoalsListItemWidget> {
  late GoalsListItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => GoalsListItemModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Container(
            width: 34.0,
            height: 34.0,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).iconButtonBG,
              shape: BoxShape.circle,
              border: Border.all(
                color: FlutterFlowTheme.of(context).iconButtonOutline,
              ),
            ),
            child: wrapWithModel(
              model: _model.circleBadgePercentageModel,
              updateCallback: () => safeSetState(() {}),
              child: CircleBadgePercentageWidget(
                progress: widget!.percentageValue,
                value: '',
                type: '',
                showLabel: false,
              ),
            ),
          ),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  valueOrDefault<String>(
                    widget!.label,
                    'Update Measurement',
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        fontSize: 18.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.normal,
                      ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 4.0, 0.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Expanded(
                        child: Text(
                          '${widget!.goalName}${widget!.lastUpdatedDate != null ? '  |  ' : ''}${widget!.lastUpdatedDate != null ? dateTimeFormat("yMMMd", widget!.lastUpdatedDate) : ''}',
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color:
                                    FlutterFlowTheme.of(context).textSecondary,
                                fontSize: 12.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.normal,
                              ),
                        ),
                      ),
                    ].divide(SizedBox(width: 4.0)),
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right,
            color: FlutterFlowTheme.of(context).iconSecondary,
            size: 24.0,
          ),
        ].divide(SizedBox(width: 8.0)),
      ),
    );
  }
}
