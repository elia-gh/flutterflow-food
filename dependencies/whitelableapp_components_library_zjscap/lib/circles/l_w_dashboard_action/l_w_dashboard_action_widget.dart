import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'l_w_dashboard_action_model.dart';
export 'l_w_dashboard_action_model.dart';

class LWDashboardActionWidget extends StatefulWidget {
  const LWDashboardActionWidget({
    super.key,
    this.label,
    this.sublabel,
    this.onTapAction,
    bool? showBrowseButton,
    this.swipeOnTapAction,
  }) : this.showBrowseButton = showBrowseButton ?? false;

  final String? label;
  final String? sublabel;
  final Future Function()? onTapAction;
  final bool showBrowseButton;
  final Future Function()? swipeOnTapAction;

  @override
  State<LWDashboardActionWidget> createState() =>
      _LWDashboardActionWidgetState();
}

class _LWDashboardActionWidgetState extends State<LWDashboardActionWidget> {
  late LWDashboardActionModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LWDashboardActionModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragEnd: (details) async {
        if (_model.offset != 100.0) {
          _model.offset = 0.0;
          _model.opacity = 0.0;
          safeSetState(() {});
        }
      },
      onHorizontalDragUpdate: (details) async {
        _model.offset = (details.delta.dx + (_model.offset!)).clamp(0, 100);
        safeSetState(() {});
        _model.opacity =
            (details.delta.dx + (_model.offset!)).abs().clamp(0, 100) / 100;
        safeSetState(() {});
      },
      child: ClipRRect(
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(),
          child: Stack(
            alignment: AlignmentDirectional(-1.0, 0.0),
            children: [
              Opacity(
                opacity: _model.opacity!,
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    await widget.swipeOnTapAction?.call();
                  },
                  child: Container(
                    width: 100.0,
                    decoration: BoxDecoration(),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          FFIcons.kreschedule,
                          color: FlutterFlowTheme.of(context).lWPrimaryText,
                          size: 24.0,
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 2.0, 0.0, 0.0),
                          child: Text(
                            'Reschedule',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: FlutterFlowTheme.of(context)
                                      .lWPrimaryText,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Transform.translate(
                offset: Offset(_model.offset!, 0.0),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 20.0,
                        height: 20.0,
                        decoration: BoxDecoration(
                          color: Color(0x656F4E07),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.check_sharp,
                          color: Color(0x66FFFFFF),
                          size: 12.0,
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              8.0, 0.0, 40.0, 0.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                valueOrDefault<String>(
                                  widget!.label,
                                  'Start your Longevity Meal Plan',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context)
                                          .lWPrimaryText,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                              Text(
                                valueOrDefault<String>(
                                  widget!.sublabel,
                                  'Commit to cooking/eating the suggested recipes for the next 7 days',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context)
                                          .lWSecondaryText,
                                      fontSize: 10.0,
                                      letterSpacing: 1.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Builder(
                        builder: (context) {
                          if (widget!.showBrowseButton == false) {
                            return InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await widget.onTapAction?.call();
                              },
                              child: Text(
                                'More >',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: Color(0xFFFFAA3A),
                                      letterSpacing: 2.0,
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                            );
                          } else {
                            return InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await widget.onTapAction?.call();
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xFF8B681E),
                                      Color(0xFFC3A152),
                                      Color(0xFF8B681E)
                                    ],
                                    stops: [0.0, 0.5, 1.0],
                                    begin: AlignmentDirectional(-0.98, -1.0),
                                    end: AlignmentDirectional(0.98, 1.0),
                                  ),
                                  borderRadius: BorderRadius.circular(50.0),
                                ),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 4.0, 16.0, 4.0),
                                  child: Text(
                                    'Browse',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'SF Pro Display',
                                          package:
                                              'whitelableapp_components_library_zjscap',
                                          color: FlutterFlowTheme.of(context)
                                              .lWPrimaryText,
                                          letterSpacing: 1.0,
                                        ),
                                  ),
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
