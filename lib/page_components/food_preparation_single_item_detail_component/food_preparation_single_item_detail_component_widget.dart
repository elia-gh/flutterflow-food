import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:whitelableapp_components_library_zjscap/badges/simple_badge_gradient/simple_badge_gradient_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/buttons/button/secondary_button/secondary_button_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/instruction_card/instruction_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/prep_food_card/prep_food_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/useful_tips_default/useful_tips_default_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'food_preparation_single_item_detail_component_model.dart';
export 'food_preparation_single_item_detail_component_model.dart';

class FoodPreparationSingleItemDetailComponentWidget extends StatefulWidget {
  const FoodPreparationSingleItemDetailComponentWidget({
    super.key,
    this.parameter1,
    this.parameter2,
    this.parameter3,
    this.parameter4,
    required this.parameter5,
    this.parameter6,
    this.parameter7,
    this.parameter8,
    this.parameter9,
    this.header,
  });

  final dynamic parameter1;
  final dynamic parameter2;
  final dynamic parameter3;
  final dynamic parameter4;
  final List<String>? parameter5;
  final dynamic parameter6;
  final dynamic parameter7;
  final dynamic parameter8;
  final dynamic parameter9;
  final Widget Function()? header;

  @override
  State<FoodPreparationSingleItemDetailComponentWidget> createState() =>
      _FoodPreparationSingleItemDetailComponentWidgetState();
}

class _FoodPreparationSingleItemDetailComponentWidgetState
    extends State<FoodPreparationSingleItemDetailComponentWidget> {
  late FoodPreparationSingleItemDetailComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(
        context, () => FoodPreparationSingleItemDetailComponentModel());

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
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 0.0),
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
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 10.0, 16.0, 0.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  child: whitelableapp_components_library_zjscap_util
                      .wrapWithModel(
                    model: _model.prepFoodCardModel,
                    updateCallback: () => safeSetState(() {}),
                    child: whitelableapp_components_library_zjscap
                        .PrepFoodCardWidget(
                      itemName: widget.parameter1!.toString(),
                      percentageValue: (functions.getFoodImportancePercentage(
                                  widget.parameter2!) *
                              100)
                          .toDouble(),
                      status: (String input) {
                        return input.toLowerCase().replaceFirstMapped(
                            RegExp(r'^\w'), (m) => m.group(0)!.toUpperCase());
                      }(widget.parameter3!.toString()),
                      isFavourite: false,
                      image: widget.parameter4?.toString(),
                      bgColorLeft: FlutterFlowTheme.of(context).bGCardPrimary1,
                      bgColorRight: FlutterFlowTheme.of(context).bGCardPrimary2,
                      onFavouriteTapAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return AlertDialog(
                              title: Text('Alert'),
                              content: Text('No API yet!'),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(alertDialogContext),
                                  child: Text('Ok'),
                                ),
                              ],
                            );
                          },
                        );
                      },
                      firstButtonIconAction: () async {},
                      secondButtonIconAction: () async {},
                      thirdButtonAction: () async {},
                      fourthButtonAction: () async {},
                      fifthButtonAction: () async {},
                      sixthButtonAction: () async {},
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 15.0, 16.0, 0.0),
            child: Builder(
              builder: (context) {
                final categoryListRow = widget.parameter5!.toList();

                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: List.generate(categoryListRow.length,
                        (categoryListRowIndex) {
                      final categoryListRowItem =
                          categoryListRow[categoryListRowIndex];
                      return whitelableapp_components_library_zjscap
                          .SimpleBadgeGradientWidget(
                        key: Key(
                            'Keyac3_${categoryListRowIndex}_of_${categoryListRow.length}'),
                        bgcolor1: FlutterFlowTheme.of(context).bGCardPrimary1,
                        fontcolor: FlutterFlowTheme.of(context).textSecondary,
                        fontsize: 12.0,
                        xPadding: 10.0,
                        yPadding: 6.0,
                        label: categoryListRowItem,
                        showIcon: false,
                        bgcolor2: FlutterFlowTheme.of(context).bGCardPrimary2,
                      );
                    }).divide(SizedBox(width: 10.0)),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      FlutterFlowTheme.of(context).bgGradientframeTop100,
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
                  border: Border.all(
                    color: FlutterFlowTheme.of(context).strokeCardPrimary,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              8.0, 5.0, 8.0, 16.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 8.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'ABOUT THIS FOOD',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SF Pro Display',
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                widget.parameter6!.toString(),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      color: FlutterFlowTheme.of(context)
                                          .textSecondary,
                                      fontSize: 16.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                            ].divide(SizedBox(height: 12.0)),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 15.0),
                          child: whitelableapp_components_library_zjscap_util
                              .wrapWithModel(
                            model: _model.usefulTipsDefaultModel,
                            updateCallback: () => safeSetState(() {}),
                            child: whitelableapp_components_library_zjscap
                                .UsefulTipsDefaultWidget(
                              borderRadius: 18.0,
                              icon: Icon(
                                Icons.lightbulb_outline_rounded,
                                color:
                                    FlutterFlowTheme.of(context).iconSecondary,
                                size: 12.0,
                              ),
                              label: 'USEFUL TIPS',
                              sublabel: widget.parameter7?.toString(),
                              labelcolor:
                                  FlutterFlowTheme.of(context).buttonPrimary1,
                              sublabelcolor:
                                  FlutterFlowTheme.of(context).textSecondary,
                              containerbgcolorleft:
                                  FlutterFlowTheme.of(context).bGCardPrimary1,
                              containerbordercolor:
                                  FlutterFlowTheme.of(context).strokePrimary,
                              innerPadding: 8.0,
                              innerBorderRadius: 12.0,
                              hideLabel: false,
                              iconContainerSize: 28.0,
                              innerCirclePadding: 2.0,
                              containerbgcolorright:
                                  FlutterFlowTheme.of(context).bGCardPrimary2,
                              buttonGradientColorLeft:
                                  FlutterFlowTheme.of(context)
                                      .bGPopupGradientTop,
                              buttonBorderColor: FlutterFlowTheme.of(context)
                                  .strokeButtonSecondary,
                              buttonGradientColorRight:
                                  FlutterFlowTheme.of(context)
                                      .bGPopupGradientBottom,
                              containerBorderColor:
                                  FlutterFlowTheme.of(context).strokePrimary,
                            ),
                          ),
                        ),
                        whitelableapp_components_library_zjscap_util
                            .wrapWithModel(
                          model: _model.warningTipsDefaultModel,
                          updateCallback: () => safeSetState(() {}),
                          child: whitelableapp_components_library_zjscap
                              .UsefulTipsDefaultWidget(
                            borderRadius: 18.0,
                            icon: FaIcon(
                              FontAwesomeIcons.exclamation,
                              color: FlutterFlowTheme.of(context).iconSecondary,
                              size: 12.0,
                            ),
                            label: 'WARNING',
                            sublabel: widget.parameter8?.toString(),
                            labelcolor: FlutterFlowTheme.of(context).errorText,
                            sublabelcolor:
                                FlutterFlowTheme.of(context).textSecondary,
                            containerbgcolorleft:
                                FlutterFlowTheme.of(context).bGCardPrimary1,
                            containerbordercolor:
                                FlutterFlowTheme.of(context).strokePrimary,
                            innerPadding: 8.0,
                            innerBorderRadius: 12.0,
                            hideLabel: false,
                            iconContainerSize: 28.0,
                            innerCirclePadding: 2.0,
                            containerbgcolorright:
                                FlutterFlowTheme.of(context).bGCardPrimary2,
                            buttonGradientColorLeft:
                                FlutterFlowTheme.of(context).bGPopupGradientTop,
                            buttonBorderColor: FlutterFlowTheme.of(context)
                                .strokeButtonSecondary,
                            buttonGradientColorRight:
                                FlutterFlowTheme.of(context)
                                    .bGPopupGradientBottom,
                            containerBorderColor:
                                FlutterFlowTheme.of(context).strokePrimary,
                          ),
                        ),
                        if (functions.checkWhyListIfHasData(
                            widget.parameter9, 'plus'))
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 20.0, 0.0, 0.0),
                            child: Container(
                              decoration: BoxDecoration(),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Text(
                                        'WHY IS IT ON MY LIST',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SF Pro Display',
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ],
                                  ),
                                  Builder(
                                    builder: (context) {
                                      final whyTextPlusRow =
                                          widget.parameter9?.toList() ?? [];

                                      return Column(
                                        mainAxisSize: MainAxisSize.max,
                                        children:
                                            List.generate(whyTextPlusRow.length,
                                                (whyTextPlusRowIndex) {
                                          final whyTextPlusRowItem =
                                              whyTextPlusRow[
                                                  whyTextPlusRowIndex];
                                          return Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Expanded(
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          0.0, 10.0, 0.0, 0.0),
                                                  child:
                                                      whitelableapp_components_library_zjscap
                                                          .InstructionCardWidget(
                                                    key: Key(
                                                        'Keyzgb_${whyTextPlusRowIndex}_of_${whyTextPlusRow.length}'),
                                                    cardLabel:
                                                        valueOrDefault<String>(
                                                      getJsonField(
                                                        whyTextPlusRowItem,
                                                        r'''$.text''',
                                                      )?.toString(),
                                                      'No description',
                                                    ),
                                                    number:
                                                        (valueOrDefault<int>(
                                                                  whyTextPlusRowIndex,
                                                                  1,
                                                                ) +
                                                                1)
                                                            .toDouble(),
                                                    numberFontSize: 24.0,
                                                    descriptionFontSize: 14.0,
                                                    descriptionColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryText,
                                                    numberColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryText,
                                                    onCardTapAction:
                                                        () async {},
                                                  ),
                                                ),
                                              ),
                                            ],
                                          );
                                        }),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        if (functions.checkWhyListIfHasData(
                            widget.parameter9, 'minus'))
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 20.0, 0.0, 0.0),
                            child: Container(
                              decoration: BoxDecoration(),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Text(
                                        'HOWEVER IT HAS BEEN REDUCED',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SF Pro Display',
                                              fontSize: 16.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                    ],
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 15.0, 0.0, 0.0),
                                    child: Builder(
                                      builder: (context) {
                                        final whyTextMinusRow =
                                            widget.parameter9?.toList() ?? [];

                                        return Column(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: List.generate(
                                              whyTextMinusRow.length,
                                              (whyTextMinusRowIndex) {
                                            final whyTextMinusRowItem =
                                                whyTextMinusRow[
                                                    whyTextMinusRowIndex];
                                            return Text(
                                              (String inputText) {
                                                return inputText == "minus"
                                                    ? true
                                                    : false;
                                              }(getJsonField(
                                                whyTextMinusRowItem,
                                                r'''$.ref''',
                                              ).toString())
                                                  ? getJsonField(
                                                      whyTextMinusRowItem,
                                                      r'''$.text''',
                                                    ).toString()
                                                  : 'No description',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .textSecondary,
                                                        fontSize: 14.0,
                                                        letterSpacing: 0.5,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                            );
                                          }).divide(SizedBox(height: 10.0)),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 20.0, 0.0, 0.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              whitelableapp_components_library_zjscap_util
                                  .wrapWithModel(
                                model: _model.secondaryButtonModel,
                                updateCallback: () => safeSetState(() {}),
                                child: whitelableapp_components_library_zjscap
                                    .SecondaryButtonWidget(
                                  buttonName: 'View/Update your Feedback here',
                                  isDisabled: false,
                                  buttonFontSize: 16.0,
                                  buttonWidth:
                                      MediaQuery.sizeOf(context).width * 0.85,
                                  hasIcon: false,
                                  buttonColor: FlutterFlowTheme.of(context)
                                      .buttonTertiaryDefault,
                                  borderColor: FlutterFlowTheme.of(context)
                                      .strokeButtonSecondary,
                                  onTap: () async {
                                    await showDialog(
                                      context: context,
                                      builder: (alertDialogContext) {
                                        return AlertDialog(
                                          title: Text('Alert'),
                                          content: Text('No UI yet'),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.pop(
                                                  alertDialogContext),
                                              child: Text('Ok'),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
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
