import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'status_badge_colored_bg_model.dart';
export 'status_badge_colored_bg_model.dart';

class StatusBadgeColoredBgWidget extends StatefulWidget {
  const StatusBadgeColoredBgWidget({
    super.key,
    required this.status,
  });

  final String? status;

  @override
  State<StatusBadgeColoredBgWidget> createState() =>
      _StatusBadgeColoredBgWidgetState();
}

class _StatusBadgeColoredBgWidgetState
    extends State<StatusBadgeColoredBgWidget> {
  late StatusBadgeColoredBgModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StatusBadgeColoredBgModel());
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
        color: valueOrDefault<Color>(
          () {
            if (widget!.status == 'Excellent') {
              return FlutterFlowTheme.of(context).badgeGreen;
            } else if ((widget!.status == 'Sometimes') ||
                (widget!.status == 'Poor')) {
              return FlutterFlowTheme.of(context).warningText;
            } else if ((widget!.status == 'Avoid') ||
                ((widget!.status == 'Strongly avoid') ||
                    (widget!.status == 'Always avoid'))) {
              return FlutterFlowTheme.of(context).errorText;
            } else if (widget!.status == 'Insight') {
              return FlutterFlowTheme.of(context).infoSecondary;
            } else if (widget!.status == 'Before') {
              return FlutterFlowTheme.of(context).archiveOrange;
            } else {
              return FlutterFlowTheme.of(context).badgeGreen;
            }
          }(),
          FlutterFlowTheme.of(context).badgeGreen,
        ),
        borderRadius: BorderRadius.circular(50.0),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(12.8, 4.0, 12.8, 4.0),
        child: AutoSizeText(
          valueOrDefault<String>(
            widget!.status,
            '---',
          ).maybeHandleOverflow(
            maxChars: 10,
            replacement: '…',
          ),
          maxLines: 1,
          minFontSize: 6.0,
          style: FlutterFlowTheme.of(context).bodyMedium.override(
                fontFamily: 'SF Pro Display',
                package: 'whitelableapp_components_library_zjscap',
                color: Colors.white,
                fontSize: 12.0,
                letterSpacing: 0.0,
              ),
        ),
      ),
    );
  }
}
