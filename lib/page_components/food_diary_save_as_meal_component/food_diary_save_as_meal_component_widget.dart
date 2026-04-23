import '/backend/api_requests/api_calls.dart';
import '/components/macro_stats_card/macro_stats_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/upload_data.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:whitelableapp_components_library_zjscap/buttons/icon_button/icon_button_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/buttons/link_button_with_icon/primary_link_button_dynamic/primary_link_button_dynamic_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/small_food_card/small_food_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:whitelableapp_components_library_zjscap/inputs/text_field_with_label_default/text_field_with_label_default_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/subcard/subcard_food_macros_no_bg/subcard_food_macros_no_bg_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'food_diary_save_as_meal_component_model.dart';
export 'food_diary_save_as_meal_component_model.dart';

class FoodDiarySaveAsMealComponentWidget extends StatefulWidget {
  const FoodDiarySaveAsMealComponentWidget({
    super.key,
    this.foodId,
    this.calories,
    required this.image,
    this.foodTitle,
    String? ingredients,
    String? minutes,
    String? servings,
    bool? isPhotoUploaded,
    this.header,
    this.addIngredientAction,
  })  : this.ingredients = ingredients ?? 'Ingredients',
        this.minutes = minutes ?? 'Minutes',
        this.servings = servings ?? 'Servings',
        this.isPhotoUploaded = isPhotoUploaded ?? false;

  final int? foodId;
  final String? calories;
  final String? image;
  final String? foodTitle;
  final String ingredients;
  final String minutes;
  final String servings;
  final bool isPhotoUploaded;
  final Widget Function()? header;
  final Future Function()? addIngredientAction;

  @override
  State<FoodDiarySaveAsMealComponentWidget> createState() =>
      _FoodDiarySaveAsMealComponentWidgetState();
}

class _FoodDiarySaveAsMealComponentWidgetState
    extends State<FoodDiarySaveAsMealComponentWidget> {
  late FoodDiarySaveAsMealComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodDiarySaveAsMealComponentModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ApiCallResponse>(
      future: RecipesGroup.getSingleRecipeCall.call(
        id: widget.foodId,
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Center(
            child: SizedBox(
              width: 50.0,
              height: 50.0,
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  FlutterFlowTheme.of(context).buttonPrimary1,
                ),
              ),
            ),
          );
        }
        final containerGetSingleRecipeResponse = snapshot.data!;

        return Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                FlutterFlowTheme.of(context).bGGradientTop,
                FlutterFlowTheme.of(context).bGGradientBottom
              ],
              stops: [0.0, 1.0],
              begin: AlignmentDirectional(0.0, -1.0),
              end: AlignmentDirectional(0, 1.0),
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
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
                  padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Expanded(
                        child: whitelableapp_components_library_zjscap_util
                            .wrapWithModel(
                          model: _model.textFieldWithLabelDefaultModel,
                          updateCallback: () => safeSetState(() {}),
                          child: whitelableapp_components_library_zjscap
                              .TextFieldWithLabelDefaultWidget(
                            hintText: 'Enter your Meal Title',
                            hintTextSize: 16.0,
                            hintTextColor:
                                FlutterFlowTheme.of(context).textPrimary,
                            initialValueTextColor:
                                FlutterFlowTheme.of(context).textPrimary,
                            labelText: 'Meal Title',
                            labelTextColor:
                                FlutterFlowTheme.of(context).textSecondary,
                            borderColor:
                                FlutterFlowTheme.of(context).strokeSecondary,
                            initialValue: '',
                            labelTextSize: 12.0,
                            initialValueTextSize: 16.0,
                            borderRadius: 12.0,
                            bgColorLeft:
                                FlutterFlowTheme.of(context).bGCardPrimary1,
                            bgColorRight:
                                FlutterFlowTheme.of(context).bGCardPrimary2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          width: 100.0,
                          height: 168.0,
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
                            borderRadius: BorderRadius.circular(4.0),
                            border: Border.all(
                              color: FlutterFlowTheme.of(context).strokePrimary,
                              width: 2.0,
                            ),
                          ),
                          child: InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              final selectedMedia =
                                  await selectMediaWithSourceBottomSheet(
                                context: context,
                                imageQuality: 85,
                                allowPhoto: true,
                              );
                              if (selectedMedia != null &&
                                  selectedMedia.every((m) => validateFileFormat(
                                      m.storagePath, context))) {
                                safeSetState(() => _model
                                    .isDataUploading_uploadDataGe6 = true);
                                var selectedUploadedFiles = <FFUploadedFile>[];

                                try {
                                  selectedUploadedFiles = selectedMedia
                                      .map((m) => FFUploadedFile(
                                            name: m.storagePath.split('/').last,
                                            bytes: m.bytes,
                                            height: m.dimensions?.height,
                                            width: m.dimensions?.width,
                                            blurHash: m.blurHash,
                                            originalFilename:
                                                m.originalFilename,
                                          ))
                                      .toList();
                                } finally {
                                  _model.isDataUploading_uploadDataGe6 = false;
                                }
                                if (selectedUploadedFiles.length ==
                                    selectedMedia.length) {
                                  safeSetState(() {
                                    _model.uploadedLocalFile_uploadDataGe6 =
                                        selectedUploadedFiles.first;
                                  });
                                } else {
                                  safeSetState(() {});
                                  return;
                                }
                              }

                              _model.isPhotoupload = true;
                              safeSetState(() {});
                            },
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                if (!widget.isPhotoUploaded)
                                  Align(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Container(
                                      decoration: BoxDecoration(),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          whitelableapp_components_library_zjscap_util
                                              .wrapWithModel(
                                            model: _model.iconButtonModel,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child:
                                                whitelableapp_components_library_zjscap
                                                    .IconButtonWidget(
                                              buttonDiameter: 48.0,
                                              borderColor:
                                                  FlutterFlowTheme.of(context)
                                                      .strokeButtonSecondary,
                                              innerPadding: 2.0,
                                              buttonColor:
                                                  FlutterFlowTheme.of(context)
                                                      .buttonSecondary,
                                              isGradient: true,
                                              buttonIcon: Icon(
                                                Icons.add,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .iconSecondary,
                                                size: 20.0,
                                              ),
                                              gradientColor1:
                                                  FlutterFlowTheme.of(context)
                                                      .bGPopupGradientTop,
                                              gradientColor2:
                                                  FlutterFlowTheme.of(context)
                                                      .bGPopupGradientBottom,
                                              isDisabled: false,
                                              buttonGradientColorLeft:
                                                  FlutterFlowTheme.of(context)
                                                      .bGPopupGradientTop,
                                              buttonGradientColorRight:
                                                  FlutterFlowTheme.of(context)
                                                      .bGPopupGradientBottom,
                                              onTapAction: () async {},
                                            ),
                                          ),
                                          Text(
                                            'Add Photo',
                                            textAlign: TextAlign.center,
                                            style: FlutterFlowTheme.of(context)
                                                .bodyLarge
                                                .override(
                                                  fontFamily: 'SF Pro Display',
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .textSecondary,
                                                  letterSpacing: 0.0,
                                                ),
                                          ),
                                        ].divide(SizedBox(height: 12.0)),
                                      ),
                                    ),
                                  ),
                                if (widget.isPhotoUploaded)
                                  Align(
                                    alignment: AlignmentDirectional(1.0, 1.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 24.0, 16.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          FaIcon(
                                            FontAwesomeIcons.pen,
                                            color: FlutterFlowTheme.of(context)
                                                .iconWhite,
                                            size: 18.75,
                                          ),
                                          Text(
                                            'Edit',
                                            style: FlutterFlowTheme.of(context)
                                                .labelLarge
                                                .override(
                                                  fontFamily: 'SF Pro Display',
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .textWhite,
                                                  letterSpacing: 0.0,
                                                ),
                                          ),
                                        ].divide(SizedBox(width: 8.0)),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).bGCardSubcard1,
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 11.9,
                        color: Color(0x08000000),
                        offset: Offset(
                          0.0,
                          4.0,
                        ),
                      )
                    ],
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16.0),
                      topRight: Radius.circular(16.0),
                    ),
                    border: Border.all(
                      color: FlutterFlowTheme.of(context).strokeCardPrimary,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 20.0, 16.0, 20.0),
                              child:
                                  whitelableapp_components_library_zjscap_util
                                      .wrapWithModel(
                                model: _model.subcardFoodMacrosNoBgModel,
                                updateCallback: () => safeSetState(() {}),
                                child: whitelableapp_components_library_zjscap
                                    .SubcardFoodMacrosNoBgWidget(
                                  statValue1: '1',
                                  statValue2: '2',
                                  statValue3: '1',
                                  statValue1FontSize: 20.0,
                                  statValue2FontSize: 20.0,
                                  statValue3labelFontSize: 20.0,
                                  labelText1: 'Ingredients',
                                  labelText2: 'Minutes',
                                  labelText3: 'Avg. Portion',
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        height: MediaQuery.sizeOf(context).height * 0.45,
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 11.9,
                              color: Color(0x08000000),
                              offset: Offset(
                                0.0,
                                4.0,
                              ),
                              spreadRadius: 0.0,
                            )
                          ],
                          gradient: LinearGradient(
                            colors: [
                              FlutterFlowTheme.of(context)
                                  .bgGradientframeTop100,
                              FlutterFlowTheme.of(context)
                                  .bgGradientframeBottom100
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
                            color:
                                FlutterFlowTheme.of(context).strokeCardPrimary,
                          ),
                        ),
                        child: SingleChildScrollView(
                          primary: false,
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 16.0, 0.0, 0.0),
                                child: Container(
                                  height: 250.0,
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                        blurRadius: 4.0,
                                        color: FlutterFlowTheme.of(context)
                                            .dropShadowS2,
                                        offset: Offset(
                                          2.0,
                                          2.0,
                                        ),
                                        spreadRadius: 0.0,
                                      )
                                    ],
                                    gradient: LinearGradient(
                                      colors: [
                                        FlutterFlowTheme.of(context)
                                            .bGCardPrimary1,
                                        FlutterFlowTheme.of(context)
                                            .bGCardPrimary2
                                      ],
                                      stops: [0.0, 1.0],
                                      begin: AlignmentDirectional(-1.0, 0.0),
                                      end: AlignmentDirectional(1.0, 0),
                                    ),
                                    borderRadius: BorderRadius.circular(12.0),
                                    border: Border.all(
                                      color: FlutterFlowTheme.of(context)
                                          .strokeCardPrimary,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(16.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.45,
                                          height: 200.0,
                                          child: custom_widgets
                                              .CustomCircularGraph(
                                            width: MediaQuery.sizeOf(context)
                                                    .width *
                                                0.45,
                                            height: 200.0,
                                            totalKcals: 1469,
                                            proteinG: 5,
                                            carbsG: 40,
                                            fatsG: 21,
                                            isCaloriesVisible: true,
                                          ),
                                        ),
                                        Container(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.3,
                                          height: 200.0,
                                          decoration: BoxDecoration(),
                                          child: wrapWithModel(
                                            model: _model.macroStatsCardModel,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: MacroStatsCardWidget(),
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 24.0)),
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    24.0, 16.0, 24.0, 16.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Ingredients',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SF Pro Display',
                                            color: FlutterFlowTheme.of(context)
                                                .textPrimary,
                                            fontSize: 20.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    24.0, 0.0, 24.0, 0.0),
                                child: Container(
                                  width: double.infinity,
                                  height: 270.0,
                                  decoration: BoxDecoration(),
                                  child: FutureBuilder<ApiCallResponse>(
                                    future: RecipesGroup
                                        .getIngredientsForASingleRecipeCall
                                        .call(
                                      id: widget.foodId,
                                    ),
                                    builder: (context, snapshot) {
                                      // Customize what your widget looks like when it's loading.
                                      if (!snapshot.hasData) {
                                        return Center(
                                          child: SizedBox(
                                            width: 50.0,
                                            height: 50.0,
                                            child: CircularProgressIndicator(
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                FlutterFlowTheme.of(context)
                                                    .buttonPrimary1,
                                              ),
                                            ),
                                          ),
                                        );
                                      }
                                      final ingredientListGetIngredientsForASingleRecipeResponse =
                                          snapshot.data!;

                                      return Builder(
                                        builder: (context) {
                                          final ingredientRow = RecipesGroup
                                              .getIngredientsForASingleRecipeCall
                                              .ingredientData(
                                                ingredientListGetIngredientsForASingleRecipeResponse
                                                    .jsonBody,
                                              )
                                              .toList();

                                          return SingleChildScrollView(
                                            primary: false,
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: List.generate(
                                                  ingredientRow.length,
                                                  (ingredientRowIndex) {
                                                final ingredientRowItem =
                                                    ingredientRow[
                                                        ingredientRowIndex];
                                                return FutureBuilder<
                                                    ApiCallResponse>(
                                                  future: FoodGuideGroup
                                                      .getSingleFoodCall
                                                      .call(
                                                    id: getJsonField(
                                                      ingredientRowItem,
                                                      r'''$.food_id''',
                                                    ).toString(),
                                                  ),
                                                  builder: (context, snapshot) {
                                                    // Customize what your widget looks like when it's loading.
                                                    if (!snapshot.hasData) {
                                                      return Center(
                                                        child: SizedBox(
                                                          width: 50.0,
                                                          height: 50.0,
                                                          child:
                                                              CircularProgressIndicator(
                                                            valueColor:
                                                                AlwaysStoppedAnimation<
                                                                    Color>(
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .buttonPrimary1,
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                    final smallFoodCardGetSingleFoodResponse =
                                                        snapshot.data!;

                                                    return whitelableapp_components_library_zjscap
                                                        .SmallFoodCardWidget(
                                                      key: Key(
                                                          'Keyycm_${ingredientRowIndex}_of_${ingredientRow.length}'),
                                                      cardLabel: valueOrDefault<
                                                          String>(
                                                        '${valueOrDefault<String>(
                                                          getJsonField(
                                                            ingredientRowItem,
                                                            r'''$.amount''',
                                                          )?.toString(),
                                                          '0',
                                                        )} ${valueOrDefault<String>(
                                                          getJsonField(
                                                            ingredientRowItem,
                                                            r'''$.unit''',
                                                          )?.toString(),
                                                          'g',
                                                        )} ${valueOrDefault<String>(
                                                          getJsonField(
                                                            ingredientRowItem,
                                                            r'''$.food_name''',
                                                          )?.toString(),
                                                          'Unknown Food',
                                                        )}',
                                                        'Unknown food',
                                                      ),
                                                      cardImage: valueOrDefault<
                                                          String>(
                                                        getJsonField(
                                                          smallFoodCardGetSingleFoodResponse
                                                              .jsonBody,
                                                          r'''$.image''',
                                                        )?.toString(),
                                                        'none',
                                                      ),
                                                      percentageValue:
                                                          valueOrDefault<int>(
                                                                getJsonField(
                                                                  smallFoodCardGetSingleFoodResponse
                                                                      .jsonBody,
                                                                  r'''$.user_importance_val''',
                                                                ),
                                                                0,
                                                              ) *
                                                              20,
                                                      description:
                                                          valueOrDefault<
                                                              String>(
                                                        getJsonField(
                                                          smallFoodCardGetSingleFoodResponse
                                                              .jsonBody,
                                                          r'''$.description''',
                                                        )?.toString(),
                                                        'No description',
                                                      ),
                                                      showIcon: true,
                                                      containerBG:
                                                          Colors.transparent,
                                                      showDivider: true,
                                                      containerHeight: 70.0,
                                                      containerBG2:
                                                          Colors.transparent,
                                                      onCardTapAction:
                                                          () async {},
                                                    );
                                                  },
                                                );
                                              }),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    24.0, 16.0, 24.0, 16.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    whitelableapp_components_library_zjscap_util
                                        .wrapWithModel(
                                      model:
                                          _model.primaryLinkButtonDynamicModel,
                                      updateCallback: () => safeSetState(() {}),
                                      child:
                                          whitelableapp_components_library_zjscap
                                              .PrimaryLinkButtonDynamicWidget(
                                        buttonName: 'Add Ingredient',
                                        isDisabled: false,
                                        buttonFontSize: 24,
                                        buttonIcon: FaIcon(
                                          FontAwesomeIcons.plus,
                                          color: FlutterFlowTheme.of(context)
                                              .buttonPrimary2,
                                          size: 16.0,
                                        ),
                                        isDisabledIcon: false,
                                        onTap: () async {
                                          await widget.addIngredientAction
                                              ?.call();
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ].divide(SizedBox(height: 8.0)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ].divide(SizedBox(height: 24.0)),
            ),
          ),
        );
      },
    );
  }
}
