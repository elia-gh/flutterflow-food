import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:whitelableapp_components_library_zjscap/cards/useful_tips_default/useful_tips_default_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:whitelableapp_components_library_zjscap/pop_up_dark/popup_light_confirmation_dialog_dynamic/popup_light_confirmation_dialog_dynamic_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:expandable/expandable.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'food_shopping_basket_component_model.dart';
export 'food_shopping_basket_component_model.dart';

class FoodShoppingBasketComponentWidget extends StatefulWidget {
  const FoodShoppingBasketComponentWidget({
    super.key,
    this.header,
  });

  final Widget Function()? header;

  @override
  State<FoodShoppingBasketComponentWidget> createState() =>
      _FoodShoppingBasketComponentWidgetState();
}

class _FoodShoppingBasketComponentWidgetState
    extends State<FoodShoppingBasketComponentWidget> {
  late FoodShoppingBasketComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodShoppingBasketComponentModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.finalTransformedBasketList =
          functions.generateSampleFoodBasketData().toList().cast<dynamic>();
      safeSetState(() {});
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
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
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).bGGradientTop2,
            FlutterFlowTheme.of(context).bGGradientBottom2
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(0.0, -1.0),
          end: AlignmentDirectional(0, 1.0),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 10.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  child: Builder(builder: (_) {
                    return widget.header != null
                        ? widget.header!()
                        : SizedBox.shrink();
                  }),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 20.0),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      FlutterFlowTheme.of(context).bGFrameGradientTop,
                      FlutterFlowTheme.of(context).bgGradientframeBottom100
                    ],
                    stops: [0.0, 1.0],
                    begin: AlignmentDirectional(0.0, -1.0),
                    end: AlignmentDirectional(0, 1.0),
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16.0),
                    topRight: Radius.circular(16.0),
                  ),
                ),
                child: SingleChildScrollView(
                  primary: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Builder(
                        builder: (context) {
                          final shoppingBasketCategoriesList =
                              _model.finalTransformedBasketList.toList();

                          return Column(
                            mainAxisSize: MainAxisSize.max,
                            children: List.generate(
                                shoppingBasketCategoriesList.length,
                                (shoppingBasketCategoriesListIndex) {
                              final shoppingBasketCategoriesListItem =
                                  shoppingBasketCategoriesList[
                                      shoppingBasketCategoriesListIndex];
                              return Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 10.0, 16.0, 16.0),
                                child: Container(
                                  width: double.infinity,
                                  color: Color(0x00000000),
                                  child: ExpandableNotifier(
                                    initialExpanded: true,
                                    child: ExpandablePanel(
                                      header: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            valueOrDefault<String>(
                                              getJsonField(
                                                shoppingBasketCategoriesListItem,
                                                r'''$.category''',
                                              )?.toString(),
                                              'Vegetables',
                                            ).maybeHandleOverflow(
                                              maxChars: 20,
                                              replacement: '…',
                                            ),
                                            maxLines: 1,
                                            style: FlutterFlowTheme.of(context)
                                                .titleLarge
                                                .override(
                                                  fontFamily: 'SF Pro Display',
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .textPrimary,
                                                  fontSize: 18.0,
                                                  letterSpacing: 0.0,
                                                ),
                                          ),
                                          Opacity(
                                            opacity: 0.7,
                                            child: Text(
                                              '${functions.getListSize(getJsonField(
                                                shoppingBasketCategoriesListItem,
                                                r'''$.ShoppingBasketList''',
                                                true,
                                              )!)} items',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .labelLarge
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .textPrimary,
                                                        letterSpacing: 0.0,
                                                      ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      collapsed: Container(),
                                      expanded: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 1.0, 0.0, 0.0),
                                        child: Builder(
                                          builder: (context) {
                                            final shoppingBasketListRowData =
                                                getJsonField(
                                              shoppingBasketCategoriesListItem,
                                              r'''$.ShoppingBasketList''',
                                            ).toList();

                                            return Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: List.generate(
                                                  shoppingBasketListRowData
                                                      .length,
                                                  (shoppingBasketListRowDataIndex) {
                                                final shoppingBasketListRowDataItem =
                                                    shoppingBasketListRowData[
                                                        shoppingBasketListRowDataIndex];
                                                return Container(
                                                  width: double.infinity,
                                                  height: 60.0,
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bGCardPrimary1,
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bGCardPrimary2
                                                      ],
                                                      stops: [0.0, 1.0],
                                                      begin:
                                                          AlignmentDirectional(
                                                              -1.0, 0.0),
                                                      end: AlignmentDirectional(
                                                          1.0, 0),
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                    border: Border.all(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .strokePrimary,
                                                    ),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(10.0, 0.0,
                                                                10.0, 0.0),
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Expanded(
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                                child: Image
                                                                    .network(
                                                                  valueOrDefault<
                                                                      String>(
                                                                    getJsonField(
                                                                      shoppingBasketListRowDataItem,
                                                                      r'''$.image''',
                                                                    )?.toString(),
                                                                    'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwyfHxmb29kfGVufDB8fHx8MTc1NDUzMjExOXww&ixlib=rb-4.1.0&q=80&w=1080',
                                                                  ),
                                                                  width: 44.0,
                                                                  height: 44.0,
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                              ),
                                                              Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            10.0,
                                                                            0.0,
                                                                            0.0,
                                                                            0.0),
                                                                child: Column(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .center,
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Text(
                                                                      getJsonField(
                                                                        shoppingBasketListRowDataItem,
                                                                        r'''$.name''',
                                                                      ).toString(),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleLarge
                                                                          .override(
                                                                            fontFamily:
                                                                                'SF Pro Display',
                                                                            color:
                                                                                FlutterFlowTheme.of(context).textPrimary,
                                                                            fontSize:
                                                                                16.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                          ),
                                                                    ),
                                                                    Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      children:
                                                                          [
                                                                        Icon(
                                                                          Icons
                                                                              .cookie_outlined,
                                                                          color:
                                                                              FlutterFlowTheme.of(context).iconSecondary,
                                                                          size:
                                                                              14.0,
                                                                        ),
                                                                        Text(
                                                                          '0 Recipe',
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .labelLarge
                                                                              .override(
                                                                                fontFamily: 'SF Pro Display',
                                                                                color: FlutterFlowTheme.of(context).textSecondary,
                                                                                fontSize: 12.0,
                                                                                letterSpacing: 0.0,
                                                                              ),
                                                                        ),
                                                                      ].divide(SizedBox(
                                                                              width: 5.0)),
                                                                    ),
                                                                  ].divide(SizedBox(
                                                                      height:
                                                                          5.0)),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                InkWell(
                                                                  splashColor:
                                                                      Colors
                                                                          .transparent,
                                                                  focusColor: Colors
                                                                      .transparent,
                                                                  hoverColor: Colors
                                                                      .transparent,
                                                                  highlightColor:
                                                                      Colors
                                                                          .transparent,
                                                                  onTap:
                                                                      () async {},
                                                                  child: FaIcon(
                                                                    FontAwesomeIcons
                                                                        .minus,
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .iconPrimary,
                                                                    size: 15.0,
                                                                  ),
                                                                ),
                                                                Column(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    Text(
                                                                      valueOrDefault<
                                                                          String>(
                                                                        getJsonField(
                                                                          shoppingBasketListRowDataItem,
                                                                          r'''$.quantity''',
                                                                        )?.toString(),
                                                                        '1',
                                                                      ),
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            fontFamily:
                                                                                'SF Pro Display',
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                          ),
                                                                    ),
                                                                    Text(
                                                                      'grams',
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .override(
                                                                            fontFamily:
                                                                                'SF Pro Display',
                                                                            color:
                                                                                FlutterFlowTheme.of(context).textSecondary,
                                                                            fontSize:
                                                                                10.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FontWeight.normal,
                                                                          ),
                                                                    ),
                                                                  ],
                                                                ),
                                                                InkWell(
                                                                  splashColor:
                                                                      Colors
                                                                          .transparent,
                                                                  focusColor: Colors
                                                                      .transparent,
                                                                  hoverColor: Colors
                                                                      .transparent,
                                                                  highlightColor:
                                                                      Colors
                                                                          .transparent,
                                                                  onTap:
                                                                      () async {},
                                                                  child: Icon(
                                                                    Icons.add,
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .iconPrimary,
                                                                    size: 16.0,
                                                                  ),
                                                                ),
                                                              ].divide(SizedBox(
                                                                  width: 7.0)),
                                                            ),
                                                            Theme(
                                                              data: ThemeData(
                                                                checkboxTheme:
                                                                    CheckboxThemeData(
                                                                  visualDensity:
                                                                      VisualDensity
                                                                          .compact,
                                                                  materialTapTargetSize:
                                                                      MaterialTapTargetSize
                                                                          .shrinkWrap,
                                                                  shape:
                                                                      RoundedRectangleBorder(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            4.8),
                                                                  ),
                                                                ),
                                                                unselectedWidgetColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .checkboxStroke,
                                                              ),
                                                              child: Checkbox(
                                                                value: _model
                                                                        .checkboxValueMap[
                                                                    shoppingBasketListRowDataItem] ??= true,
                                                                onChanged:
                                                                    (newValue) async {
                                                                  safeSetState(() =>
                                                                      _model.checkboxValueMap[
                                                                              shoppingBasketListRowDataItem] =
                                                                          newValue!);
                                                                },
                                                                side: (FlutterFlowTheme.of(context)
                                                                            .checkboxStroke !=
                                                                        null)
                                                                    ? BorderSide(
                                                                        width:
                                                                            2,
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .checkboxStroke,
                                                                      )
                                                                    : null,
                                                                activeColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .buttonPrimaryDefault2,
                                                                checkColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .grayWhite,
                                                              ),
                                                            ),
                                                          ].divide(SizedBox(
                                                              width: 5.0)),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                );
                                              }).divide(SizedBox(height: 10.0)),
                                            );
                                          },
                                        ),
                                      ),
                                      theme: ExpandableThemeData(
                                        tapHeaderToExpand: true,
                                        tapBodyToExpand: false,
                                        tapBodyToCollapse: false,
                                        headerAlignment:
                                            ExpandablePanelHeaderAlignment
                                                .center,
                                        hasIcon: true,
                                        expandIcon:
                                            Icons.keyboard_arrow_down_rounded,
                                        collapseIcon:
                                            Icons.keyboard_arrow_up_rounded,
                                        iconColor: FlutterFlowTheme.of(context)
                                            .iconSecondary,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                          );
                        },
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        child: whitelableapp_components_library_zjscap_util
                            .wrapWithModel(
                          model: _model.usefulTipsDefaultModel,
                          updateCallback: () => safeSetState(() {}),
                          child: whitelableapp_components_library_zjscap
                              .UsefulTipsDefaultWidget(
                            borderRadius: 16.0,
                            icon: Icon(
                              Icons.lightbulb_outlined,
                              color: FlutterFlowTheme.of(context).iconSecondary,
                              size: 16.0,
                            ),
                            label: '',
                            sublabel:
                                'Note: All quantities are approximate. Measurements are rounded for convenience and may not reflect exact values.',
                            labelcolor:
                                FlutterFlowTheme.of(context).textPrimary,
                            sublabelcolor:
                                FlutterFlowTheme.of(context).secondaryText,
                            containerbgcolorleft:
                                FlutterFlowTheme.of(context).bGCardPrimary1,
                            containerbordercolor: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            innerPadding: 6.0,
                            innerBorderRadius: 16.0,
                            hideLabel: true,
                            iconContainerSize: 28.0,
                            innerCirclePadding: 2.0,
                            containerbgcolorright:
                                FlutterFlowTheme.of(context).bGCardPrimary2,
                            buttonGradientColorLeft:
                                FlutterFlowTheme.of(context).bGPopupGradientTop,
                            buttonGradientColorRight:
                                FlutterFlowTheme.of(context)
                                    .bGPopupGradientBottom,
                            containerBorderColor: FlutterFlowTheme.of(context)
                                .strokeButtonSecondary,
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 16.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Builder(
                              builder: (context) => InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  await showDialog(
                                    context: context,
                                    builder: (dialogContext) {
                                      return Dialog(
                                        elevation: 0,
                                        insetPadding: EdgeInsets.zero,
                                        backgroundColor: Colors.transparent,
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0)
                                                .resolve(
                                                    Directionality.of(context)),
                                        child: whitelableapp_components_library_zjscap
                                            .PopupLightConfirmationDialogDynamicWidget(
                                          warningLabel:
                                              'Are you sure you want to  delete all recipes?',
                                          secondaryButtonName: 'Cancel',
                                          primaryButtonName: 'Delete',
                                          innerCircleColor:
                                              FlutterFlowTheme.of(context)
                                                  .buttonPrimaryDefault2,
                                          warningSubLabel:
                                              'All recipes and ingredients will be removed from your shopping list.',
                                          innerlCircleBorderColor:
                                              FlutterFlowTheme.of(context)
                                                  .buttonPrimaryDefault2,
                                          popUpIcon: FaIcon(
                                            FontAwesomeIcons.exclamation,
                                            color: FlutterFlowTheme.of(context)
                                                .iconTertiary,
                                            size: 16.0,
                                          ),
                                          button1Action: () async {
                                            Navigator.pop(context);
                                          },
                                          button2Action: () async {
                                            Navigator.pop(context);
                                            unawaited(
                                              () async {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                      'There\'s no API yet for deleting all of the recipes.',
                                                      style: TextStyle(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .textPrimary,
                                                        fontSize: 16.0,
                                                      ),
                                                    ),
                                                    duration: Duration(
                                                        milliseconds: 4000),
                                                    backgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .primaryBackground,
                                                  ),
                                                );
                                              }(),
                                            );
                                          },
                                        ),
                                      );
                                    },
                                  );
                                },
                                child: Text(
                                  'Remove All Recipes',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        color: FlutterFlowTheme.of(context)
                                            .textSecondary,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                              ),
                            ),
                            Builder(
                              builder: (context) => InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  await showDialog(
                                    context: context,
                                    builder: (dialogContext) {
                                      return Dialog(
                                        elevation: 0,
                                        insetPadding: EdgeInsets.zero,
                                        backgroundColor: Colors.transparent,
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0)
                                                .resolve(
                                                    Directionality.of(context)),
                                        child: whitelableapp_components_library_zjscap
                                            .PopupLightConfirmationDialogDynamicWidget(
                                          warningLabel:
                                              'Are you sure you want to  delete all ingredients?',
                                          secondaryButtonName: 'Cancel',
                                          primaryButtonName: 'Delete',
                                          innerCircleColor:
                                              FlutterFlowTheme.of(context)
                                                  .buttonPrimaryDefault,
                                          warningSubLabel:
                                              'All recipes and ingredients will be removed from your shopping list.',
                                          innerlCircleBorderColor:
                                              FlutterFlowTheme.of(context)
                                                  .buttonPrimaryDefault,
                                          popUpIcon: FaIcon(
                                            FontAwesomeIcons.exclamation,
                                            color: FlutterFlowTheme.of(context)
                                                .iconTertiary,
                                            size: 16.0,
                                          ),
                                          button1Action: () async {
                                            Navigator.pop(context);
                                          },
                                          button2Action: () async {
                                            Navigator.pop(context);
                                            unawaited(
                                              () async {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                      'There\'s no API yet for deleting all of the ingredients.',
                                                      style: TextStyle(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .textPrimary,
                                                        fontSize: 16.0,
                                                      ),
                                                    ),
                                                    duration: Duration(
                                                        milliseconds: 4000),
                                                    backgroundColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .primaryBackground,
                                                  ),
                                                );
                                              }(),
                                            );
                                          },
                                        ),
                                      );
                                    },
                                  );
                                },
                                child: Text(
                                  'Remove All Ingredients',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        color: FlutterFlowTheme.of(context)
                                            .textSecondary,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ].divide(SizedBox(height: 16.0)),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
