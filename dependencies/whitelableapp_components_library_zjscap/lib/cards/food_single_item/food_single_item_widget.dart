import '/badges/card_status_badge/card_status_badge_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'food_single_item_model.dart';
export 'food_single_item_model.dart';

class FoodSingleItemWidget extends StatefulWidget {
  const FoodSingleItemWidget({
    super.key,
    required this.title,
    required this.favoriteIconAction,
    required this.informationIconAction,
    required this.shoppingTipsIconAction,
    required this.graphIconAction,
    required this.unpreferredFoodIconAction,
    required this.menuIconAction,
    required this.recipeIconAction,
    required this.image,
    required this.status,
    required this.percentageValue,
    bool? isFavourite,
  }) : this.isFavourite = isFavourite ?? false;

  final String? title;
  final Future Function()? favoriteIconAction;
  final Future Function()? informationIconAction;
  final Future Function()? shoppingTipsIconAction;
  final Future Function()? graphIconAction;
  final Future Function()? unpreferredFoodIconAction;
  final Future Function()? menuIconAction;
  final Future Function()? recipeIconAction;
  final String? image;
  final String? status;
  final double? percentageValue;
  final bool isFavourite;

  @override
  State<FoodSingleItemWidget> createState() => _FoodSingleItemWidgetState();
}

class _FoodSingleItemWidgetState extends State<FoodSingleItemWidget> {
  late FoodSingleItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodSingleItemModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.isFavourite = widget!.isFavourite;
      safeSetState(() {});
    });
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
            FlutterFlowTheme.of(context).bGCardPrimary1,
            FlutterFlowTheme.of(context).bGCardPrimary2
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokeCardPrimary,
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(9.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: double.infinity,
              height: 169.0,
              decoration: BoxDecoration(),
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
                  Align(
                    alignment: AlignmentDirectional(1.0, -1.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 8.0, 0.0),
                      child: wrapWithModel(
                        model: _model.cardStatusBadgeModel,
                        updateCallback: () => safeSetState(() {}),
                        child: CardStatusBadgeWidget(
                          status: widget!.status!,
                          percentageValue: widget!.percentageValue!,
                        ),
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
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    fontSize: 18.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                  ),
                        ),
                      ),
                      InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          safeSetState(() {});
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await widget.informationIconAction?.call();
                              },
                              child: Icon(
                                Icons.info_outline,
                                color: _model.isFirstTabSelected
                                    ? FlutterFlowTheme.of(context).iconPrimary
                                    : FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                size: 24.0,
                              ),
                            ),
                            SizedBox(
                              height: 12.0,
                              child: VerticalDivider(
                                width: 1.0,
                                thickness: 1.0,
                                color: FlutterFlowTheme.of(context).gray300,
                              ),
                            ),
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await widget.shoppingTipsIconAction?.call();
                              },
                              child: Icon(
                                Icons.lightbulb_outlined,
                                color: _model.isSecondTabSelected
                                    ? FlutterFlowTheme.of(context).iconPrimary
                                    : FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                size: 24.0,
                              ),
                            ),
                            SizedBox(
                              height: 12.0,
                              child: VerticalDivider(
                                width: 1.0,
                                thickness: 1.0,
                                color: FlutterFlowTheme.of(context).gray300,
                              ),
                            ),
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await widget.graphIconAction?.call();
                              },
                              child: Icon(
                                Icons.bar_chart,
                                color: _model.isThirdTabSelected
                                    ? FlutterFlowTheme.of(context).iconPrimary
                                    : FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                size: 24.0,
                              ),
                            ),
                            SizedBox(
                              height: 12.0,
                              child: VerticalDivider(
                                width: 1.0,
                                thickness: 1.0,
                                color: FlutterFlowTheme.of(context).gray300,
                              ),
                            ),
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await widget.unpreferredFoodIconAction?.call();
                              },
                              child: FaIcon(
                                FontAwesomeIcons.thumbsDown,
                                color: _model.isFourthTabSelected
                                    ? FlutterFlowTheme.of(context).iconPrimary
                                    : FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                size: 24.0,
                              ),
                            ),
                            SizedBox(
                              height: 12.0,
                              child: VerticalDivider(
                                width: 1.0,
                                thickness: 1.0,
                                color: FlutterFlowTheme.of(context).gray300,
                              ),
                            ),
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await widget.menuIconAction?.call();
                              },
                              child: Icon(
                                Icons.list_rounded,
                                color: _model.isFifthTabSelected
                                    ? FlutterFlowTheme.of(context).iconPrimary
                                    : FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                size: 24.0,
                              ),
                            ),
                            SizedBox(
                              height: 12.0,
                              child: VerticalDivider(
                                width: 1.0,
                                thickness: 1.0,
                                color: FlutterFlowTheme.of(context).gray300,
                              ),
                            ),
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await widget.recipeIconAction?.call();
                              },
                              child: FaIcon(
                                FontAwesomeIcons.folder,
                                color: _model.isSixthTabSelected
                                    ? FlutterFlowTheme.of(context).iconPrimary
                                    : FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                size: 24.0,
                              ),
                            ),
                          ].divide(SizedBox(width: 8.0)),
                        ),
                      ),
                    ].divide(SizedBox(height: 8.0)),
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
                      widget!.isFavourite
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
