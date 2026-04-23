import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'food_overview_single_card_model.dart';
export 'food_overview_single_card_model.dart';

class FoodOverviewSingleCardWidget extends StatefulWidget {
  const FoodOverviewSingleCardWidget({
    super.key,
    required this.title,
    required this.favoriteIconAction,
    required this.image,
    this.itemDescription,
    double? innerPadding,
    this.bgCardColorLeft,
    this.bgCardColorRight,
    bool? ifFitnessBorderColor,
    this.borderColor,
  })  : this.innerPadding = innerPadding ?? 10.0,
        this.ifFitnessBorderColor = ifFitnessBorderColor ?? false;

  final String? title;
  final Future Function()? favoriteIconAction;
  final String? image;
  final String? itemDescription;
  final double innerPadding;
  final Color? bgCardColorLeft;
  final Color? bgCardColorRight;
  final bool ifFitnessBorderColor;
  final Color? borderColor;

  @override
  State<FoodOverviewSingleCardWidget> createState() =>
      _FoodOverviewSingleCardWidgetState();
}

class _FoodOverviewSingleCardWidgetState
    extends State<FoodOverviewSingleCardWidget> {
  late FoodOverviewSingleCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodOverviewSingleCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxWidth: 343.0,
      ),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: 16.0,
            color: FlutterFlowTheme.of(context).dropShadowM,
            offset: Offset(
              4.0,
              4.0,
            ),
          )
        ],
        gradient: LinearGradient(
          colors: [
            valueOrDefault<Color>(
              widget!.bgCardColorLeft,
              FlutterFlowTheme.of(context).bGCardPrimary1,
            ),
            valueOrDefault<Color>(
              widget!.bgCardColorRight,
              FlutterFlowTheme.of(context).bGCardPrimary2,
            )
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: widget!.ifFitnessBorderColor
              ? Color(0xFF2E3037)
              : FlutterFlowTheme.of(context).strokePrimary,
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(valueOrDefault<double>(
          widget!.innerPadding,
          12.0,
        )),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: double.infinity,
              height: 169.0,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4.0),
                border: Border.all(
                  color: FlutterFlowTheme.of(context).strokePrimary,
                  width: 2.0,
                ),
              ),
              child: Stack(
                children: [
                  Padding(
                    padding: EdgeInsets.all(1.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4.0),
                      child: Image.network(
                        valueOrDefault<String>(
                          widget!.image,
                          'https://images.unsplash.com/photo-1512620230221-c041ac15d906?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxMHx8Y2FjdHVzfGVufDB8fHx8MTc1MDc1MjIyMnww&ixlib=rb-4.1.0&q=80&w=1080',
                        ),
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Align(
                          alignment: AlignmentDirectional(-1.0, 0.0),
                          child: Text(
                            valueOrDefault<String>(
                              widget!.title,
                              'Title',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  fontSize: 18.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ),
                        if (widget!.itemDescription != null &&
                            widget!.itemDescription != '')
                          Align(
                            alignment: AlignmentDirectional(-1.0, 0.0),
                            child: Text(
                              valueOrDefault<String>(
                                widget!.itemDescription,
                                'Item Description',
                              ).maybeHandleOverflow(
                                maxChars: 200,
                                replacement: '…',
                              ),
                              textAlign: TextAlign.start,
                              maxLines: 2,
                              style: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    letterSpacing: 0.0,
                                  ),
                            ),
                          ),
                      ].divide(SizedBox(height: 8.0)),
                    ),
                  ),
                ),
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    await widget.favoriteIconAction?.call();
                    _model.isFavourite = !_model.isFavourite;
                    safeSetState(() {});
                  },
                  child: Icon(
                    Icons.favorite,
                    color: valueOrDefault<Color>(
                      _model.isFavourite
                          ? FlutterFlowTheme.of(context).progressAvoid
                          : FlutterFlowTheme.of(context).iconTertiary,
                      FlutterFlowTheme.of(context).iconTertiary,
                    ),
                    size: 24.0,
                  ),
                ),
              ].divide(SizedBox(width: 8.0)),
            ),
          ].divide(SizedBox(height: 9.0)),
        ),
      ),
    );
  }
}
