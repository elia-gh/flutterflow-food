import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'general_text_header_model.dart';
export 'general_text_header_model.dart';

class GeneralTextHeaderWidget extends StatefulWidget {
  const GeneralTextHeaderWidget({
    super.key,
    this.header,
    this.subtext,
    this.headerFontSize,
    this.headerFontColor,
    this.subtextFontSize,
    this.subtextFontColor,
  });

  final String? header;
  final String? subtext;
  final double? headerFontSize;
  final Color? headerFontColor;
  final double? subtextFontSize;
  final Color? subtextFontColor;

  @override
  State<GeneralTextHeaderWidget> createState() =>
      _GeneralTextHeaderWidgetState();
}

class _GeneralTextHeaderWidgetState extends State<GeneralTextHeaderWidget> {
  late GeneralTextHeaderModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => GeneralTextHeaderModel());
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
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                valueOrDefault<String>(
                  widget!.subtext,
                  'subtext',
                ),
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: valueOrDefault<Color>(
                        widget!.subtextFontColor,
                        FlutterFlowTheme.of(context).textSecondary,
                      ),
                      fontSize: valueOrDefault<double>(
                        widget!.subtextFontSize,
                        16.0,
                      ),
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.normal,
                    ),
              ),
              Text(
                valueOrDefault<String>(
                  widget!.header,
                  'header',
                ),
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: valueOrDefault<Color>(
                        widget!.headerFontColor,
                        FlutterFlowTheme.of(context).textPrimary,
                      ),
                      fontSize: valueOrDefault<double>(
                        widget!.headerFontSize,
                        24.0,
                      ),
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.normal,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
