import '/badges/protocol_circle_badge_percentage/protocol_circle_badge_percentage_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'protocol_card_badge_model.dart';
export 'protocol_card_badge_model.dart';

class ProtocolCardBadgeWidget extends StatefulWidget {
  const ProtocolCardBadgeWidget({
    super.key,
    required this.percentageValue,
    this.status,
  });

  final double? percentageValue;
  final String? status;

  @override
  State<ProtocolCardBadgeWidget> createState() =>
      _ProtocolCardBadgeWidgetState();
}

class _ProtocolCardBadgeWidgetState extends State<ProtocolCardBadgeWidget> {
  late ProtocolCardBadgeModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProtocolCardBadgeModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 73.0,
      height: 73.0,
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
          color: Colors.transparent,
          width: 1.0,
        ),
      ),
      child: Stack(
        alignment: AlignmentDirectional(0.0, 0.0),
        children: [
          Container(
            width: 64.0,
            height: 64.0,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).grayWhite,
              shape: BoxShape.circle,
            ),
            child: wrapWithModel(
              model: _model.protocolCircleBadgePercentageModel,
              updateCallback: () => safeSetState(() {}),
              child: ProtocolCircleBadgePercentageWidget(
                progress: valueOrDefault<double>(
                  widget!.percentageValue,
                  12.0,
                ),
                value: widget!.status,
                showLabel: false,
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${valueOrDefault<String>(
                  widget!.percentageValue?.toString(),
                  '0',
                )}%',
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: Colors.black,
                      fontSize: 9.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              Text(
                'MATCH',
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: Colors.black,
                      fontSize: 5.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
