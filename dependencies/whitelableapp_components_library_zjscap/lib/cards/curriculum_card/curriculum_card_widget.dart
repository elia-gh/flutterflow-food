import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'curriculum_card_model.dart';
export 'curriculum_card_model.dart';

class CurriculumCardWidget extends StatefulWidget {
  const CurriculumCardWidget({
    super.key,
    String? label,
    this.onTap,
    this.labelColor,
    this.labelSize,
    this.subLabel,
    this.sublabelColor,
    this.sublabelSize,
  }) : this.label = label ?? 'label text';

  final String label;
  final Future Function()? onTap;
  final Color? labelColor;
  final double? labelSize;
  final String? subLabel;
  final Color? sublabelColor;
  final double? sublabelSize;

  @override
  State<CurriculumCardWidget> createState() => _CurriculumCardWidgetState();
}

class _CurriculumCardWidgetState extends State<CurriculumCardWidget> {
  late CurriculumCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CurriculumCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        await widget.onTap?.call();
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(5.0, 0.0, 5.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          valueOrDefault<String>(
                            widget!.label,
                            'Module 1: Introduction',
                          ).maybeHandleOverflow(
                            maxChars: 40,
                            replacement: '…',
                          ),
                          maxLines: 1,
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: valueOrDefault<Color>(
                                      widget!.labelColor,
                                      FlutterFlowTheme.of(context).textPrimary,
                                    ),
                                    fontSize: valueOrDefault<double>(
                                      widget!.labelSize,
                                      16.0,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                    lineHeight: 1.5,
                                  ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(5.0, 0.0, 5.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          valueOrDefault<String>(
                            widget!.subLabel,
                            'Overview of the course',
                          ).maybeHandleOverflow(
                            maxChars: 40,
                            replacement: '…',
                          ),
                          maxLines: 1,
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color: valueOrDefault<Color>(
                                  widget!.sublabelColor,
                                  FlutterFlowTheme.of(context).textSecondary,
                                ),
                                fontSize: valueOrDefault<double>(
                                  widget!.sublabelSize,
                                  14.0,
                                ),
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.normal,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
              ].divide(SizedBox(height: 2.0)),
            ),
            Divider(
              thickness: 1.0,
              color: FlutterFlowTheme.of(context).gray300,
            ),
          ],
        ),
      ),
    );
  }
}
