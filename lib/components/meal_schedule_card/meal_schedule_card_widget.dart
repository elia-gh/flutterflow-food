import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'meal_schedule_card_model.dart';
export 'meal_schedule_card_model.dart';

class MealScheduleCardWidget extends StatefulWidget {
  const MealScheduleCardWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.description,
  });

  final String? title;
  final String? subtitle;
  final String? description;

  @override
  State<MealScheduleCardWidget> createState() => _MealScheduleCardWidgetState();
}

class _MealScheduleCardWidgetState extends State<MealScheduleCardWidget> {
  late MealScheduleCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MealScheduleCardModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(20.0, 24.0, 20.0, 0.0),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 4.0),
            child: Text(
              valueOrDefault<String>(
                widget.title,
                'Breakfast',
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'SF Pro Display',
                    fontSize: 20.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 16.0),
            child: Text(
              valueOrDefault<String>(
                widget.subtitle,
                'Between 6:00am and 8:00am',
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'SF Pro Display',
                    color: FlutterFlowTheme.of(context).textSecondary,
                    fontSize: 16.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ),
          Text(
            valueOrDefault<String>(
              widget.description,
              'This is a good time to provide the body plenty of easily digested nutrients, which is important for your body type. That means foods that are well cooked or foods that are broken down into a smoothie, though well-cooked is preferable.',
            ),
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'SF Pro Display',
                  color: FlutterFlowTheme.of(context).textSecondary,
                  fontSize: 16.0,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.normal,
                ),
          ),
        ],
      ),
    );
  }
}
