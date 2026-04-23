import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'graph_header_model.dart';
export 'graph_header_model.dart';

class GraphHeaderWidget extends StatefulWidget {
  const GraphHeaderWidget({
    super.key,
    this.headerRichTextSpan1,
    this.headerRichTextSpan2,
    this.richTextSpan1FontSize,
    this.richTextSpan1FontColor,
    this.richTextSpan2FontSize,
    this.richTextSpan2FontColor,
    this.subtext,
    this.subtextFontSize,
    this.subTextFontColor,
  });

  final String? headerRichTextSpan1;
  final String? headerRichTextSpan2;
  final double? richTextSpan1FontSize;
  final Color? richTextSpan1FontColor;
  final double? richTextSpan2FontSize;
  final Color? richTextSpan2FontColor;
  final String? subtext;
  final double? subtextFontSize;
  final Color? subTextFontColor;

  @override
  State<GraphHeaderWidget> createState() => _GraphHeaderWidgetState();
}

class _GraphHeaderWidgetState extends State<GraphHeaderWidget> {
  late GraphHeaderModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => GraphHeaderModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              textScaler: MediaQuery.of(context).textScaler,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: valueOrDefault<String>(
                      widget!.headerRichTextSpan1,
                      'header',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: widget!.richTextSpan1FontColor,
                          fontSize: valueOrDefault<double>(
                            widget!.richTextSpan1FontSize,
                            60.0,
                          ),
                          letterSpacing: 0.0,
                        ),
                  ),
                  TextSpan(
                    text: valueOrDefault<String>(
                      widget!.headerRichTextSpan2,
                      'header',
                    ),
                    style: TextStyle(
                      color: widget!.richTextSpan2FontColor,
                      fontSize: widget!.richTextSpan2FontSize,
                    ),
                  )
                ],
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      letterSpacing: 0.0,
                    ),
              ),
            ),
            Text(
              valueOrDefault<String>(
                widget!.subtext,
                'subtext',
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    color: widget!.subTextFontColor,
                    fontSize: widget!.subtextFontSize,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w300,
                  ),
            ),
          ],
        ),
      ],
    );
  }
}
