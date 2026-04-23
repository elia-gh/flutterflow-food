import '/buttons/button/primary_button/primary_button_widget.dart';
import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/cards/food_card_remove_list/food_card_remove_list_widget.dart';
import '/cards/food_search_result_card/food_search_result_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/inputs/textfield/textfield_widget.dart';
import '/list_items/list_item_checkbox/list_item_checkbox_widget.dart';
import 'dart:ui';
import 'package:expandable/expandable.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'recipe_custom_filter_model.dart';
export 'recipe_custom_filter_model.dart';

class RecipeCustomFilterWidget extends StatefulWidget {
  const RecipeCustomFilterWidget({
    super.key,
    required this.filterName,
    this.filterDescription,
    required this.primaryButtonName,
    required this.primaryButtonIsDisabled,
    required this.primaryButtonAction,
    required this.showPrimaryButton,
    required this.secondaryButtonName,
    required this.secondaryButtonIsDisabled,
    required this.secondaryButtonAction,
    required this.buttonsWidth,
    required this.buttonsHeight,
    required this.buttonsFontSize,
    required this.foodFilterData,
    this.showSecondaryButton,
    this.onToggledOn,
    this.onToggledOff,
    String? favoriteRecipesText,
    this.favoriteRecipesTextColor,
    double? favoriteRecipesTextSize,
    String? foodsToIncludeText,
    this.foodsToIncludeTextColor,
    double? foodsToIncludeTextSize,
    bool? checkBoxInitialValue,
    this.checkedColor,
    this.checkBoxBorderColor,
    this.showDivider,
  })  : this.favoriteRecipesText = favoriteRecipesText ?? 'Favorite Recipes',
        this.favoriteRecipesTextSize = favoriteRecipesTextSize ?? 14.0,
        this.foodsToIncludeText = foodsToIncludeText ?? 'FOODS TO INCLUDE',
        this.foodsToIncludeTextSize = foodsToIncludeTextSize ?? 14.0,
        this.checkBoxInitialValue = checkBoxInitialValue ?? false;

  final String? filterName;
  final String? filterDescription;
  final String? primaryButtonName;
  final bool? primaryButtonIsDisabled;
  final Future Function()? primaryButtonAction;
  final bool? showPrimaryButton;
  final String? secondaryButtonName;
  final bool? secondaryButtonIsDisabled;
  final Future Function()? secondaryButtonAction;
  final double? buttonsWidth;
  final double? buttonsHeight;
  final int? buttonsFontSize;
  final dynamic foodFilterData;
  final bool? showSecondaryButton;
  final Future Function()? onToggledOn;
  final Future Function()? onToggledOff;
  final String favoriteRecipesText;
  final Color? favoriteRecipesTextColor;
  final double favoriteRecipesTextSize;
  final String foodsToIncludeText;
  final Color? foodsToIncludeTextColor;
  final double foodsToIncludeTextSize;
  final bool checkBoxInitialValue;
  final Color? checkedColor;
  final Color? checkBoxBorderColor;
  final bool? showDivider;

  @override
  State<RecipeCustomFilterWidget> createState() =>
      _RecipeCustomFilterWidgetState();
}

class _RecipeCustomFilterWidgetState extends State<RecipeCustomFilterWidget> {
  late RecipeCustomFilterModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RecipeCustomFilterModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 8.0),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 64.0,
                height: 4.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).bGPopupGradientTop,
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  blurRadius: 16.0,
                  color: FlutterFlowTheme.of(context).dropShadowM,
                  offset: Offset(
                    4.0,
                    4.0,
                  ),
                  spreadRadius: 0.0,
                )
              ],
              gradient: LinearGradient(
                colors: [
                  FlutterFlowTheme.of(context).bGPopupGradientTop,
                  FlutterFlowTheme.of(context).bGPopupGradientBottom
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
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 24.0, 16.0, 24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        valueOrDefault<String>(
                          widget!.filterName,
                          'Filters',
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              fontSize: 20.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (widget!.showSecondaryButton ?? true)
                            wrapWithModel(
                              model: _model.secondaryButtonModel,
                              updateCallback: () => safeSetState(() {}),
                              child: SecondaryButtonWidget(
                                buttonName: widget!.secondaryButtonName,
                                isDisabled: widget!.secondaryButtonIsDisabled,
                                buttonFontSize:
                                    widget!.buttonsFontSize?.toDouble(),
                                buttonWidth: widget!.buttonsWidth,
                                buttonHeight: widget!.buttonsHeight,
                                hasIcon: false,
                                buttonColor: FlutterFlowTheme.of(context)
                                    .buttonSecondary,
                                borderColor: FlutterFlowTheme.of(context)
                                    .strokeButtonSecondary,
                                onTap: () async {
                                  await widget.secondaryButtonAction?.call();
                                },
                              ),
                            ),
                          wrapWithModel(
                            model: _model.primaryButtonModel,
                            updateCallback: () => safeSetState(() {}),
                            child: PrimaryButtonWidget(
                              buttonWidth: widget!.buttonsWidth,
                              buttonHeight: widget!.buttonsHeight,
                              buttonName: widget!.primaryButtonName,
                              isDisabled: widget!.primaryButtonIsDisabled,
                              buttonFontSize:
                                  widget!.buttonsFontSize?.toDouble(),
                              borderColor: FlutterFlowTheme.of(context)
                                  .strokeButtonSecondary,
                              buttonGradientColor1: FlutterFlowTheme.of(context)
                                  .buttonPrimaryDefault2,
                              buttonGradientColor2: FlutterFlowTheme.of(context)
                                  .buttonPrimaryDefault,
                              textColor: FlutterFlowTheme.of(context).textWhite,
                              onTap: () async {
                                await widget.primaryButtonAction?.call();
                              },
                            ),
                          ),
                        ].divide(SizedBox(width: 4.0)),
                      ),
                    ],
                  ),
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 12.0, 0.0, 0.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            valueOrDefault<String>(
                                              widget!.favoriteRecipesText,
                                              'Favorite Recipes',
                                            ),
                                            textAlign: TextAlign.start,
                                            style: FlutterFlowTheme.of(context)
                                                .labelMedium
                                                .override(
                                                  fontFamily: 'SF Pro Display',
                                                  package:
                                                      'whitelableapp_components_library_zjscap',
                                                  color: valueOrDefault<Color>(
                                                    widget!
                                                        .favoriteRecipesTextColor,
                                                    FlutterFlowTheme.of(context)
                                                        .textSecondary,
                                                  ),
                                                  fontSize:
                                                      valueOrDefault<double>(
                                                    widget!
                                                        .favoriteRecipesTextSize,
                                                    14.0,
                                                  ),
                                                  letterSpacing: 0.0,
                                                ),
                                          ),
                                          Theme(
                                            data: ThemeData(
                                              checkboxTheme: CheckboxThemeData(
                                                visualDensity:
                                                    VisualDensity.compact,
                                                materialTapTargetSize:
                                                    MaterialTapTargetSize
                                                        .shrinkWrap,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          6.0),
                                                ),
                                              ),
                                              unselectedWidgetColor:
                                                  valueOrDefault<Color>(
                                                widget!.checkBoxBorderColor,
                                                FlutterFlowTheme.of(context)
                                                    .checkboxStroke,
                                              ),
                                            ),
                                            child: Checkbox(
                                              value: _model.checkboxValue ??=
                                                  widget!.checkBoxInitialValue,
                                              onChanged: (newValue) async {
                                                safeSetState(() => _model
                                                    .checkboxValue = newValue!);
                                                if (newValue!) {
                                                  await widget.onToggledOn
                                                      ?.call();
                                                } else {
                                                  await widget.onToggledOff
                                                      ?.call();
                                                }
                                              },
                                              side: (valueOrDefault<Color>(
                                                        widget!
                                                            .checkBoxBorderColor,
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .checkboxStroke,
                                                      ) !=
                                                      null)
                                                  ? BorderSide(
                                                      width: 2,
                                                      color:
                                                          valueOrDefault<Color>(
                                                        widget!
                                                            .checkBoxBorderColor,
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .checkboxStroke,
                                                      )!,
                                                    )
                                                  : null,
                                              activeColor:
                                                  valueOrDefault<Color>(
                                                widget!.checkedColor,
                                                FlutterFlowTheme.of(context)
                                                    .buttonPrimaryDefault2,
                                              ),
                                              checkColor:
                                                  FlutterFlowTheme.of(context)
                                                      .info,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Divider(
                                        thickness: 1.0,
                                        color: FlutterFlowTheme.of(context)
                                            .strokeSecondary,
                                      ),
                                    ],
                                  ),
                                ),
                                Stack(
                                  children: [
                                    Container(
                                      width: double.infinity,
                                      height: 81.29,
                                      decoration: BoxDecoration(),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            valueOrDefault<String>(
                                              widget!.foodsToIncludeText,
                                              'FOODS TO INCLUDE',
                                            ),
                                            textAlign: TextAlign.start,
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily: 'SF Pro Display',
                                                  package:
                                                      'whitelableapp_components_library_zjscap',
                                                  color: valueOrDefault<Color>(
                                                    widget!
                                                        .foodsToIncludeTextColor,
                                                    FlutterFlowTheme.of(context)
                                                        .textPrimary,
                                                  ),
                                                  fontSize:
                                                      valueOrDefault<double>(
                                                    widget!
                                                        .foodsToIncludeTextSize,
                                                    14.0,
                                                  ),
                                                  letterSpacing: 1.0,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    6.0, 0.0, 6.0, 0.0),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  colors: [
                                                    FlutterFlowTheme.of(context)
                                                        .bGCardPrimary1,
                                                    FlutterFlowTheme.of(context)
                                                        .bGCardPrimary2
                                                  ],
                                                  stops: [0.0, 1.0],
                                                  begin: AlignmentDirectional(
                                                      -1.0, 0.0),
                                                  end: AlignmentDirectional(
                                                      1.0, 0),
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(12.0),
                                                border: Border.all(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .strokeSecondary,
                                                  width: 1.0,
                                                ),
                                              ),
                                              child: wrapWithModel(
                                                model: _model.textfieldModel,
                                                updateCallback: () =>
                                                    safeSetState(() {}),
                                                child: TextfieldWidget(
                                                  hintText: 'Add an ingredient',
                                                  hintTextSize: 16.0,
                                                  hintTextColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .textSecondary,
                                                  initialValueTextColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .textSecondary,
                                                  initialValueText: '',
                                                  initialValueTextSize: 16.0,
                                                  bgColor: Colors.transparent,
                                                  height: 56.0,
                                                  borderColor:
                                                      Colors.transparent,
                                                  focusBorderColor:
                                                      Colors.transparent,
                                                  errorBorderColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .error,
                                                  borderRadiusTopRight: 12.0,
                                                  borderRadiusBottomLeft: 12.0,
                                                  borderRadiusBottomRight: 12.0,
                                                  borderRadiusTopLeft: 12.0,
                                                  onChange: () async {
                                                    _model.isTyping = true;
                                                    _model.showRemoveList =
                                                        false;
                                                    safeSetState(() {});
                                                  },
                                                ),
                                              ),
                                            ),
                                          ),
                                        ].divide(SizedBox(height: 12.0)),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          6.0, 70.0, 6.0, 0.0),
                                      child: Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(),
                                        child: Stack(
                                          children: [
                                            if (_model.isTyping &&
                                                (_model.showRemoveList != true))
                                              Container(
                                                width: double.infinity,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .bGCardPrimary1,
                                                  borderRadius:
                                                      BorderRadius.only(
                                                    bottomLeft:
                                                        Radius.circular(12.0),
                                                    bottomRight:
                                                        Radius.circular(12.0),
                                                  ),
                                                  border: Border.all(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .strokeSecondary,
                                                    width: 1.0,
                                                  ),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          16.0, 8.0, 16.0, 8.0),
                                                  child: Builder(
                                                    builder: (context) {
                                                      final searchResultrow =
                                                          FFAppState()
                                                              .searchIngResult
                                                              .toList();

                                                      return ListView.builder(
                                                        padding:
                                                            EdgeInsets.zero,
                                                        primary: false,
                                                        shrinkWrap: true,
                                                        scrollDirection:
                                                            Axis.vertical,
                                                        itemCount:
                                                            searchResultrow
                                                                .length,
                                                        itemBuilder: (context,
                                                            searchResultrowIndex) {
                                                          final searchResultrowItem =
                                                              searchResultrow[
                                                                  searchResultrowIndex];
                                                          return FoodSearchResultCardWidget(
                                                            key: Key(
                                                                'Keythn_${searchResultrowIndex}_of_${searchResultrow.length}'),
                                                            itemName:
                                                                getJsonField(
                                                              searchResultrowItem,
                                                              r'''$.title''',
                                                            ).toString(),
                                                            foodStatus:
                                                                getJsonField(
                                                              searchResultrowItem,
                                                              r'''$.status''',
                                                            ).toString(),
                                                            progressValue: 1.0,
                                                            itemNameSize: 14.0,
                                                            itemNameColor:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .textPrimary,
                                                            showDivider:
                                                                searchResultrowIndex >
                                                                    1,
                                                            onCardTapAction:
                                                                () async {
                                                              _model.showRemoveList =
                                                                  true;
                                                              _model.isTyping =
                                                                  false;
                                                              safeSetState(
                                                                  () {});
                                                            },
                                                          );
                                                        },
                                                      );
                                                    },
                                                  ),
                                                ),
                                              ),
                                            if (_model.showRemoveList)
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 16.0, 0.0, 0.0),
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    boxShadow: [
                                                      BoxShadow(
                                                        blurRadius: 4.0,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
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
                                                      width: 2.0,
                                                    ),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsets.all(8.0),
                                                    child: ListView(
                                                      padding: EdgeInsets.zero,
                                                      primary: false,
                                                      shrinkWrap: true,
                                                      scrollDirection:
                                                          Axis.vertical,
                                                      children: [
                                                        Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          child: wrapWithModel(
                                                            model: _model
                                                                .foodCardRemoveListModel,
                                                            updateCallback: () =>
                                                                safeSetState(
                                                                    () {}),
                                                            child:
                                                                FoodCardRemoveListWidget(
                                                              imageSize: 64.0,
                                                              imageRadius: 20.0,
                                                              image:
                                                                  'https://images.unsplash.com/photo-1614336215203-05a588f74627?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHw2fHxicm9jY29saXxlbnwwfHx8fDE3NTA3NDI5Njd8MA&ixlib=rb-4.1.0&q=80&w=1080',
                                                              itemName:
                                                                  'Spinach',
                                                              foodStatus:
                                                                  'Excellent',
                                                              progressValue:
                                                                  1.0,
                                                              rightIcon: Icon(
                                                                Icons
                                                                    .delete_outline,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .iconSecondary,
                                                                size: 24.0,
                                                              ),
                                                              itemNameSize:
                                                                  14.0,
                                                              itemNameColor:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .textPrimary,
                                                              onCardTapAction:
                                                                  () async {
                                                                FFAppState()
                                                                    .removeAtIndexFromSearchIngResult(
                                                                        0);
                                                                safeSetState(
                                                                    () {});
                                                              },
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
                                    ),
                                  ],
                                ),
                              ].divide(SizedBox(height: 10.0)),
                            ),
                            Builder(
                              builder: (context) {
                                final category = getJsonField(
                                  widget!.foodFilterData,
                                  r'''$[:]''',
                                ).toList();

                                return ListView.separated(
                                  padding: EdgeInsets.zero,
                                  primary: false,
                                  shrinkWrap: true,
                                  scrollDirection: Axis.vertical,
                                  itemCount: category.length,
                                  separatorBuilder: (_, __) =>
                                      SizedBox(height: 16.0),
                                  itemBuilder: (context, categoryIndex) {
                                    final categoryItem =
                                        category[categoryIndex];
                                    return Container(
                                      child: Container(
                                        width: double.infinity,
                                        color: Color(0x00000000),
                                        child: ExpandableNotifier(
                                          initialExpanded: true,
                                          child: ExpandablePanel(
                                            header: Text(
                                              getJsonField(
                                                categoryItem,
                                                r'''$.category''',
                                              ).toString(),
                                              textAlign: TextAlign.start,
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .titleLarge
                                                  .override(
                                                    fontFamily:
                                                        'SF Pro Display',
                                                    package:
                                                        'whitelableapp_components_library_zjscap',
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .textPrimary,
                                                    fontSize: 14.0,
                                                    letterSpacing: 1.0,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                            ),
                                            collapsed: Container(),
                                            expanded: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                if (valueOrDefault<bool>(
                                                  _model.hasClickedSeeMore,
                                                  false,
                                                ))
                                                  Builder(
                                                    builder: (context) {
                                                      final subcategory =
                                                          getJsonField(
                                                        categoryItem,
                                                        r'''$.items''',
                                                      ).toList();

                                                      return ListView.builder(
                                                        padding:
                                                            EdgeInsets.zero,
                                                        shrinkWrap: true,
                                                        scrollDirection:
                                                            Axis.vertical,
                                                        itemCount:
                                                            subcategory.length,
                                                        itemBuilder: (context,
                                                            subcategoryIndex) {
                                                          final subcategoryItem =
                                                              subcategory[
                                                                  subcategoryIndex];
                                                          return Container(
                                                            decoration:
                                                                BoxDecoration(),
                                                            child:
                                                                wrapWithModel(
                                                              model: _model
                                                                  .listItemCheckboxModels1
                                                                  .getModel(
                                                                getJsonField(
                                                                  subcategoryItem,
                                                                  r'''$.label''',
                                                                ).toString(),
                                                                subcategoryIndex,
                                                              ),
                                                              updateCallback: () =>
                                                                  safeSetState(
                                                                      () {}),
                                                              child:
                                                                  ListItemCheckboxWidget(
                                                                key: Key(
                                                                  'Keyvog_${getJsonField(
                                                                    subcategoryItem,
                                                                    r'''$.label''',
                                                                  ).toString()}',
                                                                ),
                                                                listItem:
                                                                    getJsonField(
                                                                  subcategoryItem,
                                                                  r'''$.value''',
                                                                ).toString(),
                                                                checkboxInitialValue:
                                                                    false,
                                                                checkedColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .buttonPrimaryDefault2,
                                                                checkboxBorderColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .checkboxStroke,
                                                                textColor: FlutterFlowTheme.of(
                                                                        context)
                                                                    .textSecondary,
                                                                textFontSize:
                                                                    14,
                                                                showDivider:
                                                                    true,
                                                                subtext: '',
                                                                subtextSize:
                                                                    16.0,
                                                                subtextColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .textSecondary,
                                                                hasSubtext:
                                                                    false,
                                                                onToggledOn:
                                                                    () async {
                                                                  await widget
                                                                      .onToggledOn
                                                                      ?.call();
                                                                },
                                                                onToggledOff:
                                                                    () async {
                                                                  await widget
                                                                      .onToggledOff
                                                                      ?.call();
                                                                },
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      );
                                                    },
                                                  ),
                                                if (!valueOrDefault<bool>(
                                                  _model.hasClickedSeeMore,
                                                  true,
                                                ))
                                                  Builder(
                                                    builder: (context) {
                                                      final subcategory =
                                                          getJsonField(
                                                        categoryItem,
                                                        r'''$.items''',
                                                      )
                                                              .toList()
                                                              .take(3)
                                                              .toList();

                                                      return ListView.builder(
                                                        padding:
                                                            EdgeInsets.zero,
                                                        shrinkWrap: true,
                                                        scrollDirection:
                                                            Axis.vertical,
                                                        itemCount:
                                                            subcategory.length,
                                                        itemBuilder: (context,
                                                            subcategoryIndex) {
                                                          final subcategoryItem =
                                                              subcategory[
                                                                  subcategoryIndex];
                                                          return Container(
                                                            decoration:
                                                                BoxDecoration(),
                                                            child:
                                                                wrapWithModel(
                                                              model: _model
                                                                  .listItemCheckboxModels2
                                                                  .getModel(
                                                                getJsonField(
                                                                  subcategoryItem,
                                                                  r'''$.label''',
                                                                ).toString(),
                                                                subcategoryIndex,
                                                              ),
                                                              updateCallback: () =>
                                                                  safeSetState(
                                                                      () {}),
                                                              child:
                                                                  ListItemCheckboxWidget(
                                                                key: Key(
                                                                  'Keybe5_${getJsonField(
                                                                    subcategoryItem,
                                                                    r'''$.label''',
                                                                  ).toString()}',
                                                                ),
                                                                listItem:
                                                                    getJsonField(
                                                                  subcategoryItem,
                                                                  r'''$.value''',
                                                                ).toString(),
                                                                checkboxInitialValue:
                                                                    false,
                                                                checkedColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .buttonPrimaryDefault2,
                                                                checkboxBorderColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .checkboxStroke,
                                                                textColor: FlutterFlowTheme.of(
                                                                        context)
                                                                    .textSecondary,
                                                                textFontSize:
                                                                    14,
                                                                showDivider:
                                                                    true,
                                                                subtextSize:
                                                                    16.0,
                                                                subtextColor:
                                                                    FlutterFlowTheme.of(
                                                                            context)
                                                                        .textSecondary,
                                                                hasSubtext:
                                                                    false,
                                                                onToggledOn:
                                                                    () async {
                                                                  await widget
                                                                      .onToggledOn
                                                                      ?.call();
                                                                },
                                                                onToggledOff:
                                                                    () async {
                                                                  await widget
                                                                      .onToggledOff
                                                                      ?.call();
                                                                },
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                      );
                                                    },
                                                  ),
                                                if (((List<String>? itemSize) {
                                                      return (itemSize?.length ??
                                                                  0) >
                                                              3
                                                          ? true
                                                          : false;
                                                    }((getJsonField(
                                                      categoryItem,
                                                      r'''$.items''',
                                                      true,
                                                    ) as List?)
                                                        ?.map<String>(
                                                            (e) => e.toString())
                                                        .toList()
                                                        .cast<String>())) &&
                                                    !valueOrDefault<bool>(
                                                      _model.hasClickedSeeMore,
                                                      false,
                                                    ))
                                                  InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      _model.hasClickedSeeMore =
                                                          true;
                                                      safeSetState(() {});
                                                    },
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        GradientText(
                                                          'See more',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                fontFamily:
                                                                    'SF Pro Display',
                                                                package:
                                                                    'whitelableapp_components_library_zjscap',
                                                                color: Colors
                                                                    .transparent,
                                                                fontSize: 16.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                          colors: [
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .buttonPrimaryDefault2,
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .buttonPrimaryDefault2
                                                          ],
                                                          gradientDirection:
                                                              GradientDirection
                                                                  .ltr,
                                                          gradientType:
                                                              GradientType
                                                                  .linear,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                if (((List<String>? itemSize) {
                                                      return (itemSize?.length ??
                                                                  0) >
                                                              3
                                                          ? true
                                                          : false;
                                                    }((getJsonField(
                                                      categoryItem,
                                                      r'''$.items''',
                                                      true,
                                                    ) as List?)
                                                        ?.map<String>(
                                                            (e) => e.toString())
                                                        .toList()
                                                        .cast<String>())) &&
                                                    valueOrDefault<bool>(
                                                      _model.hasClickedSeeMore,
                                                      false,
                                                    ))
                                                  InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      _model.hasClickedSeeMore =
                                                          false;
                                                      safeSetState(() {});
                                                    },
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        GradientText(
                                                          'See less',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                fontFamily:
                                                                    'SF Pro Display',
                                                                package:
                                                                    'whitelableapp_components_library_zjscap',
                                                                color: Colors
                                                                    .transparent,
                                                                fontSize: 16.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                          colors: [
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .buttonPrimaryDefault2,
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .buttonPrimaryDefault2
                                                          ],
                                                          gradientDirection:
                                                              GradientDirection
                                                                  .ltr,
                                                          gradientType:
                                                              GradientType
                                                                  .linear,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                              ].divide(SizedBox(height: 12.0)),
                                            ),
                                            theme: ExpandableThemeData(
                                              tapHeaderToExpand: true,
                                              tapBodyToExpand: false,
                                              tapBodyToCollapse: false,
                                              headerAlignment:
                                                  ExpandablePanelHeaderAlignment
                                                      .center,
                                              hasIcon: true,
                                              iconSize: 20.0,
                                              iconColor:
                                                  FlutterFlowTheme.of(context)
                                                      .iconSecondary,
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                          ].divide(SizedBox(height: 16.0)),
                        ),
                      ),
                    ),
                  ),
                ].divide(SizedBox(height: 24.0)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
