import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'track_dash_metrics_card_model.dart';
export 'track_dash_metrics_card_model.dart';

class TrackDashMetricsCardWidget extends StatefulWidget {
  const TrackDashMetricsCardWidget({
    super.key,
    this.percentValue,
    this.description,
    this.onTapAction,
  });

  final int? percentValue;
  final String? description;
  final Future Function()? onTapAction;

  @override
  State<TrackDashMetricsCardWidget> createState() =>
      _TrackDashMetricsCardWidgetState();
}

class _TrackDashMetricsCardWidgetState
    extends State<TrackDashMetricsCardWidget> {
  late TrackDashMetricsCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TrackDashMetricsCardModel());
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
      height: 124.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Nutrition today',
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        fontSize: 18.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.normal,
                      ),
                ),
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    await widget.onTapAction?.call();
                  },
                  child: Icon(
                    FFIcons.krightOpenBig,
                    color: FlutterFlowTheme.of(context).iconSecondary,
                    size: 16.0,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          valueOrDefault<String>(
                            widget!.percentValue?.toString(),
                            '[percentValue]',
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    fontSize: 32.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                        ),
                        Text(
                          '%',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                        ),
                      ].divide(SizedBox(width: 8.0)),
                    ),
                    Text(
                      valueOrDefault<String>(
                        widget!.description,
                        '[description]',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: FlutterFlowTheme.of(context).textSecondary,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.normal,
                          ),
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      width: 6.0,
                      height: 28.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).gray300,
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                    ),
                    Container(
                      width: 6.0,
                      height: 41.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).gray300,
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                    ),
                    Container(
                      width: 6.0,
                      height: 24.0,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            FlutterFlowTheme.of(context).buttonPrimary1,
                            Color(0xFF175BCC),
                            Color(0x00FFFFFF),
                            Color(0xB3FFFFFF),
                            Color(0x00FFFFFF)
                          ],
                          stops: [0.0, 1.0, 1.0, 1.0, 1.0],
                          begin: AlignmentDirectional(0.0, -1.0),
                          end: AlignmentDirectional(0, 1.0),
                        ),
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                    ),
                  ].divide(SizedBox(width: 3.0)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
