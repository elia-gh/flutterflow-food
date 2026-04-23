import '/badges/circle_badge_percentage/circle_badge_percentage_widget.dart';
import '/badges/status_badge_colored_bg/status_badge_colored_bg_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'food_card_status_badge_model.dart';
export 'food_card_status_badge_model.dart';

class FoodCardStatusBadgeWidget extends StatefulWidget {
  const FoodCardStatusBadgeWidget({
    super.key,
    required this.status,
    required this.percentageValue,
  });

  final String? status;
  final double? percentageValue;

  @override
  State<FoodCardStatusBadgeWidget> createState() =>
      _FoodCardStatusBadgeWidgetState();
}

class _FoodCardStatusBadgeWidgetState extends State<FoodCardStatusBadgeWidget> {
  late FoodCardStatusBadgeModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodCardStatusBadgeModel());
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
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).gray50,
            FlutterFlowTheme.of(context).gray200
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(0.0, -1.0),
          end: AlignmentDirectional(0, 1.0),
        ),
        shape: BoxShape.circle,
      ),
      child: Stack(
        alignment: AlignmentDirectional(0.0, 1.0),
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 10.0),
            child: Container(
              width: 72.0,
              height: 72.0,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    FlutterFlowTheme.of(context).gray50,
                    FlutterFlowTheme.of(context).gray200
                  ],
                  stops: [0.0, 1.0],
                  begin: AlignmentDirectional(-1.0, 0.0),
                  end: AlignmentDirectional(1.0, 0),
                ),
                shape: BoxShape.circle,
                border: Border.all(
                  color: FlutterFlowTheme.of(context).iconButtonOutline,
                  width: 1.0,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(2.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).grayWhite,
                    shape: BoxShape.circle,
                  ),
                  child: Stack(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    children: [
                      wrapWithModel(
                        model: _model.circleBadgePercentageModel,
                        updateCallback: () => safeSetState(() {}),
                        child: CircleBadgePercentageWidget(
                          progress: valueOrDefault<double>(
                            widget!.percentageValue,
                            1.0,
                          ),
                          value: widget!.status,
                          type: 'large',
                          showLabel: false,
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${valueOrDefault<String>(
                              widget!.percentageValue?.toString(),
                              '10',
                            )}%',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: FlutterFlowTheme.of(context).grayBlack,
                                  fontSize: 14.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,
                                  lineHeight: 1.2,
                                ),
                          ),
                          Text(
                            'MATCH',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: FlutterFlowTheme.of(context).grayBlack,
                                  fontSize: 8.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          wrapWithModel(
            model: _model.statusBadgeColoredBgModel,
            updateCallback: () => safeSetState(() {}),
            child: StatusBadgeColoredBgWidget(
              status: widget!.status!,
            ),
          ),
        ],
      ),
    );
  }
}
