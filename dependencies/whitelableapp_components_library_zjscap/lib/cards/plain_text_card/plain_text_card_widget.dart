import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'plain_text_card_model.dart';
export 'plain_text_card_model.dart';

class PlainTextCardWidget extends StatefulWidget {
  const PlainTextCardWidget({
    super.key,
    required this.itemName,
    this.subtext1,
    String? subtext2,
    this.itemNameFontSize,
    this.subtextFontSize,
    this.itemNameFontColor,
    this.subtextFontColor,
    bool? hasImage,
    this.imageUrl,
  })  : this.subtext2 = subtext2 ?? '',
        this.hasImage = hasImage ?? false;

  final String? itemName;
  final String? subtext1;
  final String subtext2;
  final double? itemNameFontSize;
  final double? subtextFontSize;
  final Color? itemNameFontColor;
  final Color? subtextFontColor;
  final bool hasImage;
  final dynamic imageUrl;

  @override
  State<PlainTextCardWidget> createState() => _PlainTextCardWidgetState();
}

class _PlainTextCardWidgetState extends State<PlainTextCardWidget> {
  late PlainTextCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PlainTextCardModel());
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
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).bGCardPrimary1,
            FlutterFlowTheme.of(context).bGCardPrimary2
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokePrimary,
          width: 2.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16.0, 12.0, 16.0, 12.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget!.hasImage)
              ClipRRect(
                borderRadius: BorderRadius.circular(6.0),
                child: Container(
                  width: 64.0,
                  height: 64.0,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6.0),
                    border: Border.all(
                      color: FlutterFlowTheme.of(context).strokeWhite,
                      width: 1.0,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(0.0),
                    child: Image.network(
                      widget!.imageUrl!.toString(),
                      width: 64.0,
                      height: 64.0,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          valueOrDefault<String>(
                            widget!.itemName,
                            '--',
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: valueOrDefault<Color>(
                                      widget!.itemNameFontColor,
                                      FlutterFlowTheme.of(context).textPrimary,
                                    ),
                                    fontSize: valueOrDefault<double>(
                                      widget!.itemNameFontSize,
                                      18.0,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    lineHeight: 1.5,
                                  ),
                        ),
                      ),
                    ].divide(SizedBox(width: 4.0)),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        valueOrDefault<String>(
                          widget!.subtext1,
                          '--',
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: valueOrDefault<Color>(
                                widget!.subtextFontColor,
                                FlutterFlowTheme.of(context).textSecondary,
                              ),
                              fontSize: valueOrDefault<double>(
                                widget!.subtextFontSize,
                                12.0,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.normal,
                              lineHeight: 1.3,
                            ),
                      ),
                      SizedBox(
                        height: 11.0,
                        child: VerticalDivider(
                          width: 1.0,
                          thickness: 1.0,
                          color: FlutterFlowTheme.of(context).strokeTertiary,
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Text(
                            valueOrDefault<String>(
                              widget!.subtext2,
                              '--',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: valueOrDefault<Color>(
                                    widget!.subtextFontColor,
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
                        ].divide(SizedBox(width: 4.0)),
                      ),
                    ].divide(SizedBox(width: 8.0)),
                  ),
                ].divide(SizedBox(height: 6.0)),
              ),
            ),
          ].divide(SizedBox(width: 14.0)),
        ),
      ),
    );
  }
}
