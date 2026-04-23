import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'notification_card_model.dart';
export 'notification_card_model.dart';

class NotificationCardWidget extends StatefulWidget {
  const NotificationCardWidget({
    super.key,
    required this.containerRadius,
    required this.contentXpadding,
    required this.contentYPadding,
    required this.notifHeader,
    required this.notifContent,
    required this.time,
  });

  final double? containerRadius;
  final double? contentXpadding;
  final double? contentYPadding;
  final String? notifHeader;
  final String? notifContent;
  final String? time;

  @override
  State<NotificationCardWidget> createState() => _NotificationCardWidgetState();
}

class _NotificationCardWidgetState extends State<NotificationCardWidget> {
  late NotificationCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NotificationCardModel());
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
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        boxShadow: [
          BoxShadow(
            blurRadius: 16.0,
            color: Color(0x33000000),
            offset: Offset(
              4.0,
              4.0,
            ),
          )
        ],
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.containerRadius,
          24.0,
        )),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
            valueOrDefault<double>(
              widget!.contentXpadding,
              16.0,
            ),
            valueOrDefault<double>(
              widget!.contentYPadding,
              16.0,
            ),
            valueOrDefault<double>(
              widget!.contentXpadding,
              16.0,
            ),
            valueOrDefault<double>(
              widget!.contentYPadding,
              16.0,
            )),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(50.0),
                  child: Image.network(
                    'https://images.unsplash.com/photo-1632516643720-e7f5d7d6ecc9?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHw5fHxjaXJjbGV8ZW58MHx8fHwxNzUxMjQ2Mzg0fDA&ixlib=rb-4.1.0&q=80&w=1080',
                    width: 44.0,
                    height: 44.0,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: Text(
                    valueOrDefault<String>(
                      widget!.notifHeader,
                      '--',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: FlutterFlowTheme.of(context).primaryText,
                          fontSize: 18.0,
                          letterSpacing: 0.0,
                        ),
                  ),
                ),
                Builder(
                  builder: (context) {
                    if (widget!.time != null && widget!.time != '') {
                      return Text(
                        valueOrDefault<String>(
                          widget!.time,
                          '--',
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: FlutterFlowTheme.of(context).textSecondary,
                              fontSize: 13.0,
                              letterSpacing: 0.0,
                            ),
                      );
                    } else {
                      return Icon(
                        Icons.chevron_right,
                        color: FlutterFlowTheme.of(context).secondaryText,
                        size: 24.0,
                      );
                    }
                  },
                ),
              ].divide(SizedBox(width: 20.0)),
            ),
            Align(
              alignment: AlignmentDirectional(-1.0, 0.0),
              child: Text(
                valueOrDefault<String>(
                  widget!.notifContent,
                  '--',
                ),
                textAlign: TextAlign.start,
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      letterSpacing: 0.0,
                    ),
              ),
            ),
          ].divide(SizedBox(height: 12.0)),
        ),
      ),
    );
  }
}
