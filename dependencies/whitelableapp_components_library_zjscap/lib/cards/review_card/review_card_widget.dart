import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/graphs/rating_list_item/rating_list_item_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'review_card_model.dart';
export 'review_card_model.dart';

class ReviewCardWidget extends StatefulWidget {
  const ReviewCardWidget({
    super.key,
    required this.containerBorder,
    required this.containerbg,
    required this.containerInnerPadding,
    this.avatarDiameter,
    required this.avatarUrl,
    this.name,
    this.nameFontSize,
    this.nameFontColor,
    this.subtext,
    this.subtextFontSize,
    this.subtextFontColor,
    this.imageRadius,
    this.imageHeight,
    this.imageReviewUrl,
    this.startRatingCount,
    this.starRatingValue,
    required this.reviewDescription,
    this.starRatingSize,
    this.ratingActiveColor,
    this.ratingInactiveColor,
  });

  final double? containerBorder;
  final Color? containerbg;
  final double? containerInnerPadding;
  final double? avatarDiameter;
  final String? avatarUrl;
  final String? name;
  final double? nameFontSize;
  final Color? nameFontColor;
  final String? subtext;
  final double? subtextFontSize;
  final Color? subtextFontColor;
  final double? imageRadius;
  final double? imageHeight;
  final String? imageReviewUrl;
  final int? startRatingCount;
  final double? starRatingValue;
  final String? reviewDescription;
  final double? starRatingSize;
  final Color? ratingActiveColor;
  final Color? ratingInactiveColor;

  @override
  State<ReviewCardWidget> createState() => _ReviewCardWidgetState();
}

class _ReviewCardWidgetState extends State<ReviewCardWidget> {
  late ReviewCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ReviewCardModel());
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
        color: valueOrDefault<Color>(
          widget!.containerbg,
          Colors.white,
        ),
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.containerBorder,
          16.0,
        )),
        border: Border.all(
          color: Color(0xCCFFFFFF),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(valueOrDefault<double>(
          widget!.containerInnerPadding,
          12.0,
        )),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 1.0,
                        color: Color(0x19000000),
                        offset: Offset(
                          0.0,
                          1.0,
                        ),
                      )
                    ],
                    shape: BoxShape.circle,
                  ),
                  child: Visibility(
                    visible:
                        widget!.avatarUrl != null && widget!.avatarUrl != '',
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 8.0, 0.0),
                      child: Container(
                        width: valueOrDefault<double>(
                          widget!.avatarDiameter,
                          44.0,
                        ),
                        height: valueOrDefault<double>(
                          widget!.avatarDiameter,
                          44.0,
                        ),
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                        ),
                        child: Image.network(
                          valueOrDefault<String>(
                            widget!.avatarUrl,
                            'https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (widget!.name != null && widget!.name != '')
                        Text(
                          valueOrDefault<String>(
                            widget!.name,
                            '--',
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: valueOrDefault<Color>(
                                      widget!.nameFontColor,
                                      FlutterFlowTheme.of(context).textPrimary,
                                    ),
                                    fontSize: valueOrDefault<double>(
                                      widget!.nameFontSize,
                                      14.0,
                                    ),
                                    letterSpacing: 0.0,
                                  ),
                        ),
                      if (widget!.subtext != null && widget!.subtext != '')
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 2.0, 0.0, 0.0),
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
                                    widget!.subtextFontColor,
                                    FlutterFlowTheme.of(context).textSecondary,
                                  ),
                                  fontSize: valueOrDefault<double>(
                                    widget!.subtextFontSize,
                                    12.0,
                                  ),
                                  letterSpacing: 0.0,
                                ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            wrapWithModel(
              model: _model.ratingListItemModel,
              updateCallback: () => safeSetState(() {}),
              child: RatingListItemWidget(
                ratingValue: valueOrDefault<double>(
                  widget!.starRatingValue,
                  0.0,
                ),
                itemCount: valueOrDefault<int>(
                  widget!.startRatingCount,
                  5,
                ),
                activeColor: widget!.ratingActiveColor!,
                inactiveColor: widget!.ratingInactiveColor!,
                iconSize: valueOrDefault<double>(
                  widget!.starRatingSize,
                  24.0,
                ),
                ratingTextValue: widget!.reviewDescription!,
                fontSize: 14.0,
                showDivider: false,
              ),
            ),
            if (widget!.imageReviewUrl != null && widget!.imageReviewUrl != '')
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  borderRadius: BorderRadius.circular(valueOrDefault<double>(
                    widget!.imageRadius,
                    4.0,
                  )),
                  border: Border.all(
                    color: Color(0xCBFFFFFF),
                    width: 2.0,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.network(
                    valueOrDefault<String>(
                      widget!.imageReviewUrl,
                      'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHw0fHxmb29kfGVufDB8fHx8MTc1MTQ1NTQzNnww&ixlib=rb-4.1.0&q=80&w=1080',
                    ),
                    width: double.infinity,
                    height: valueOrDefault<double>(
                      widget!.imageHeight,
                      200.0,
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
