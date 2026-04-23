import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'goals_bottomsheet_options_item_model.dart';
export 'goals_bottomsheet_options_item_model.dart';

class GoalsBottomsheetOptionsItemWidget extends StatefulWidget {
  const GoalsBottomsheetOptionsItemWidget({
    super.key,
    this.icon,
    this.label,
    this.sublabel,
  });

  final Widget? icon;
  final String? label;
  final String? sublabel;

  @override
  State<GoalsBottomsheetOptionsItemWidget> createState() =>
      _GoalsBottomsheetOptionsItemWidgetState();
}

class _GoalsBottomsheetOptionsItemWidgetState
    extends State<GoalsBottomsheetOptionsItemWidget> {
  late GoalsBottomsheetOptionsItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => GoalsBottomsheetOptionsItemModel());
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
          if (widget!.icon != null)
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 12.0, 0.0),
              child: Container(
                width: 48.0,
                height: 48.0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: FlutterFlowTheme.of(context).iconButtonOutline,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.all(4.0),
                  child: Container(
                    width: double.infinity,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).iconButtonBG,
                      shape: BoxShape.circle,
                    ),
                    child: widget!.icon!,
                  ),
                ),
              ),
            ),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (widget!.label != null && widget!.label != '')
                  Text(
                    valueOrDefault<String>(
                      widget!.label,
                      'Edit',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          fontSize: 16.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                if (widget!.sublabel != null && widget!.sublabel != '')
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 2.0, 0.0, 0.0),
                    child: Text(
                      valueOrDefault<String>(
                        widget!.sublabel,
                        'Make changes to this goal details',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: FlutterFlowTheme.of(context).textSecondary,
                            fontSize: 14.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.normal,
                          ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
