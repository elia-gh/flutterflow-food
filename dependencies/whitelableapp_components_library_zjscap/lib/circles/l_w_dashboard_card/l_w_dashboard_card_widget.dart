import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'l_w_dashboard_card_model.dart';
export 'l_w_dashboard_card_model.dart';

class LWDashboardCardWidget extends StatefulWidget {
  const LWDashboardCardWidget({
    super.key,
    this.title,
    this.isNew,
    this.description,
    this.url,
    this.circleType,
    this.onTapPlayButton,
  });

  final String? title;
  final bool? isNew;
  final String? description;
  final String? url;
  final String? circleType;
  final Future Function()? onTapPlayButton;

  @override
  State<LWDashboardCardWidget> createState() => _LWDashboardCardWidgetState();
}

class _LWDashboardCardWidgetState extends State<LWDashboardCardWidget> {
  late LWDashboardCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LWDashboardCardModel());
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
        boxShadow: [
          BoxShadow(
            blurRadius: 4.0,
            color: FlutterFlowTheme.of(context).dropShadowM,
            offset: Offset(
              2.0,
              2.0,
            ),
          )
        ],
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).lWCardGradient1,
            FlutterFlowTheme.of(context).lWCardGradient2
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, -0.87),
          end: AlignmentDirectional(1.0, 0.87),
        ),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: Color(0x05FFFFFF),
          width: 2.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Container(
              width: 44.0,
              height: 44.0,
              decoration: BoxDecoration(
                color: Color(0x08FFFFFF),
                borderRadius: BorderRadius.circular(6.0),
              ),
              child: Padding(
                padding: EdgeInsets.all(1.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6.0),
                  child: Image.network(
                    'https://images.unsplash.com/photo-1618077360395-f3068be8e001?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHw1fHxtYW4lMjB3aXRoJTIwZ2xhc3Nlc3xlbnwwfHx8fDE3NTY4NzczNjV8MA&ixlib=rb-4.1.0&q=80&w=400',
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 0.0, 0.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (widget!.isNew == true)
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 4.0, 0.0),
                            child: Container(
                              width: 8.0,
                              height: 8.0,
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
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                          Text(
                            'NEW',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: FlutterFlowTheme.of(context)
                                      .lWSecondaryText,
                                  fontSize: 12.0,
                                  letterSpacing: 2.0,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ],
                      ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 40.0, 0.0),
                      child: Text(
                        (widget!.title!).toUpperCase(),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: FlutterFlowTheme.of(context).lWPrimaryText,
                              fontSize: 14.0,
                              letterSpacing: 2.0,
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            wrapWithModel(
              model: _model.iconButtonModel,
              updateCallback: () => safeSetState(() {}),
              child: IconButtonWidget(
                borderColor: Color(0x09EA5DA1),
                isGradient: false,
                buttonIcon: Icon(
                  Icons.play_arrow,
                  color: FlutterFlowTheme.of(context).iconSecondary,
                  size: 20.0,
                ),
                isDisabled: false,
                buttonColor: Color(0xFF47362F),
                onTapAction: () async {
                  await widget.onTapPlayButton?.call();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
