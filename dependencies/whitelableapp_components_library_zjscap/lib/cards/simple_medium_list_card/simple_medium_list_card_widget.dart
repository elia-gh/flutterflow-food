import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'simple_medium_list_card_model.dart';
export 'simple_medium_list_card_model.dart';

class SimpleMediumListCardWidget extends StatefulWidget {
  const SimpleMediumListCardWidget({
    super.key,
    this.containerRadius,
    this.containerInnerPadding,
    this.imageSize,
    this.imageurl,
    this.label,
    this.subtext,
    this.labelFontSize,
    this.labelColor,
    this.subtextFontSize,
    this.subtextColor,
    this.containerBGColor,
    this.onTapAction,
  });

  final double? containerRadius;
  final double? containerInnerPadding;
  final double? imageSize;
  final String? imageurl;
  final String? label;
  final String? subtext;
  final double? labelFontSize;
  final Color? labelColor;
  final double? subtextFontSize;
  final Color? subtextColor;
  final Color? containerBGColor;
  final Future Function()? onTapAction;

  @override
  State<SimpleMediumListCardWidget> createState() =>
      _SimpleMediumListCardWidgetState();
}

class _SimpleMediumListCardWidgetState
    extends State<SimpleMediumListCardWidget> {
  late SimpleMediumListCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SimpleMediumListCardModel());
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
        await widget.onTapAction?.call();
      },
      child: Container(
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
              FlutterFlowTheme.of(context).cardGradient1,
              FlutterFlowTheme.of(context).cardGradient2
            ],
            stops: [0.0, 1.0],
            begin: AlignmentDirectional(-1.0, -0.87),
            end: AlignmentDirectional(1.0, 0.87),
          ),
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: FlutterFlowTheme.of(context).strokePrimary,
            width: 2.0,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(valueOrDefault<double>(
            widget!.containerInnerPadding,
            8.0,
          )),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 14.0, 0.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.network(
                    widget!.imageurl!,
                    width: valueOrDefault<double>(
                      widget!.imageSize,
                      64.0,
                    ),
                    height: valueOrDefault<double>(
                      widget!.imageSize,
                      64.0,
                    ),
                    fit: BoxFit.cover,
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
                          '--',
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: valueOrDefault<Color>(
                                widget!.labelColor,
                                FlutterFlowTheme.of(context).textPrimary,
                              ),
                              fontSize: valueOrDefault<double>(
                                widget!.labelFontSize,
                                16.0,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.normal,
                            ),
                      ),
                    if (widget!.subtext != null && widget!.subtext != '')
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 6.0, 0.0, 0.0),
                        child: Text(
                          valueOrDefault<String>(
                            widget!.subtext,
                            '--',
                          ),
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color: valueOrDefault<Color>(
                                  widget!.subtextColor,
                                  FlutterFlowTheme.of(context).textSecondary,
                                ),
                                fontSize: valueOrDefault<double>(
                                  widget!.subtextFontSize,
                                  12.0,
                                ),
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
        ),
      ),
    );
  }
}
