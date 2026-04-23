import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'insights_card_model.dart';
export 'insights_card_model.dart';

class InsightsCardWidget extends StatefulWidget {
  const InsightsCardWidget({
    super.key,
    this.label,
    this.labelSize,
    this.labelColor,
    this.pagesText,
    required this.imageWidth,
    required this.imageHeight,
    required this.image,
    this.imageRadius,
    this.content,
    this.contentSize,
    this.contentColor,
    this.containerRadius,
    this.pagesTextSize,
    this.pagesTextColor,
    this.boldTextContent,
  });

  final String? label;
  final double? labelSize;
  final Color? labelColor;
  final String? pagesText;
  final double? imageWidth;
  final double? imageHeight;
  final String? image;
  final double? imageRadius;
  final String? content;
  final double? contentSize;
  final Color? contentColor;
  final double? containerRadius;
  final double? pagesTextSize;
  final Color? pagesTextColor;
  final String? boldTextContent;

  @override
  State<InsightsCardWidget> createState() => _InsightsCardWidgetState();
}

class _InsightsCardWidgetState extends State<InsightsCardWidget> {
  late InsightsCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => InsightsCardModel());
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
        boxShadow: [
          BoxShadow(
            blurRadius: 16.0,
            color: Color(0x0000000D),
            offset: Offset(
              4.0,
              4.0,
            ),
          )
        ],
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).bGCardPrimary1,
            FlutterFlowTheme.of(context).bGCardPrimary2
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.87),
          end: AlignmentDirectional(1.0, -0.87),
        ),
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.containerRadius,
          16.0,
        )),
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokePrimary,
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  valueOrDefault<String>(
                    widget!.label,
                    'Insights',
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        color: valueOrDefault<Color>(
                          widget!.labelColor,
                          FlutterFlowTheme.of(context).primaryText,
                        ),
                        fontSize: valueOrDefault<double>(
                          widget!.labelSize,
                          16.0,
                        ),
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w500,
                      ),
                ),
                Text(
                  valueOrDefault<String>(
                    widget!.pagesText,
                    'page',
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        color: valueOrDefault<Color>(
                          widget!.pagesTextColor,
                          FlutterFlowTheme.of(context).textSecondary,
                        ),
                        fontSize: valueOrDefault<double>(
                          widget!.pagesTextSize,
                          12.0,
                        ),
                        letterSpacing: 0.0,
                      ),
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(valueOrDefault<double>(
                    widget!.imageRadius,
                    8.0,
                  )),
                  child: Image.network(
                    widget!.image!,
                    width: valueOrDefault<double>(
                      widget!.imageWidth,
                      84.0,
                    ),
                    height: valueOrDefault<double>(
                      widget!.imageHeight,
                      84.0,
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
                Flexible(
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (widget!.boldTextContent != null &&
                          widget!.boldTextContent != '')
                        Flexible(
                          child: RichText(
                            textScaler: MediaQuery.of(context).textScaler,
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: valueOrDefault<String>(
                                    widget!.boldTextContent,
                                    'Improve Your Sleep Tonight: ',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        package:
                                            'whitelableapp_components_library_zjscap',
                                        color: valueOrDefault<Color>(
                                          widget!.contentColor,
                                          FlutterFlowTheme.of(context)
                                              .secondaryText,
                                        ),
                                        fontSize: valueOrDefault<double>(
                                          widget!.contentSize,
                                          14.0,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                                TextSpan(
                                  text: valueOrDefault<String>(
                                    widget!.content,
                                    'try to keep a consistent bedtime even on weekends – your body’s internal clock will thank you!',
                                  ),
                                  style: TextStyle(),
                                )
                              ],
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: valueOrDefault<Color>(
                                      widget!.contentColor,
                                      FlutterFlowTheme.of(context)
                                          .secondaryText,
                                    ),
                                    fontSize: valueOrDefault<double>(
                                      widget!.contentSize,
                                      14.0,
                                    ),
                                    letterSpacing: 0.0,
                                  ),
                            ),
                          ),
                        ),
                      if (widget!.boldTextContent == null ||
                          widget!.boldTextContent == '')
                        Flexible(
                          child: Text(
                            valueOrDefault<String>(
                              widget!.content,
                              'content',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: valueOrDefault<Color>(
                                    widget!.contentColor,
                                    FlutterFlowTheme.of(context).secondaryText,
                                  ),
                                  fontSize: valueOrDefault<double>(
                                    widget!.contentSize,
                                    14.0,
                                  ),
                                  letterSpacing: 0.0,
                                ),
                          ),
                        ),
                    ],
                  ),
                ),
              ].divide(SizedBox(width: 12.0)),
            ),
          ].divide(SizedBox(height: 16.0)),
        ),
      ),
    );
  }
}
