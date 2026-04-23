import '/buttons/button/primary_button/primary_button_widget.dart';
import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/list_items/list_item_checkbox/list_item_checkbox_widget.dart';
import 'dart:ui';
import 'package:expandable/expandable.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'filter_model.dart';
export 'filter_model.dart';

class FilterWidget extends StatefulWidget {
  const FilterWidget({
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
    required this.filterData,
    this.showSecondaryButton,
    this.onToggledOn,
    this.onToggledOff,
  });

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
  final dynamic filterData;
  final bool? showSecondaryButton;
  final Future Function()? onToggledOn;
  final Future Function()? onToggledOff;

  @override
  State<FilterWidget> createState() => _FilterWidgetState();
}

class _FilterWidgetState extends State<FilterWidget> {
  late FilterModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FilterModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.end,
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
            width: 375.0,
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
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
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
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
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
                              children: [
                                if (widget!.showSecondaryButton ?? true)
                                  wrapWithModel(
                                    model: _model.secondaryButtonModel,
                                    updateCallback: () => safeSetState(() {}),
                                    child: SecondaryButtonWidget(
                                      buttonName: widget!.secondaryButtonName,
                                      isDisabled:
                                          widget!.secondaryButtonIsDisabled,
                                      buttonFontSize:
                                          widget!.buttonsFontSize?.toDouble(),
                                      buttonWidth: widget!.buttonsWidth,
                                      buttonHeight: widget!.buttonsHeight,
                                      onTap: () async {
                                        await widget.secondaryButtonAction
                                            ?.call();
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
                                    buttonGradientColor1:
                                        FlutterFlowTheme.of(context)
                                            .buttonPrimaryDefault2,
                                    buttonGradientColor2:
                                        FlutterFlowTheme.of(context)
                                            .buttonPrimaryDefault,
                                    textColor:
                                        FlutterFlowTheme.of(context).textWhite,
                                    onTap: () async {
                                      await widget.primaryButtonAction?.call();
                                    },
                                  ),
                                ),
                              ].divide(SizedBox(width: 4.0)),
                            ),
                          ],
                        ),
                        if (widget!.filterDescription != null &&
                            widget!.filterDescription != '')
                          Align(
                            alignment: AlignmentDirectional(-1.0, 0.0),
                            child: Text(
                              valueOrDefault<String>(
                                widget!.filterDescription,
                                'Description',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                            ),
                          ),
                      ].divide(SizedBox(height: 16.0)),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(),
                      child: Builder(
                        builder: (context) {
                          final category = getJsonField(
                            widget!.filterData,
                            r'''$[:]''',
                          ).toList();

                          return ListView.separated(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            scrollDirection: Axis.vertical,
                            itemCount: category.length,
                            separatorBuilder: (_, __) => SizedBox(height: 16.0),
                            itemBuilder: (context, categoryIndex) {
                              final categoryItem = category[categoryIndex];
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
                                        style: FlutterFlowTheme.of(context)
                                            .titleLarge
                                            .override(
                                              fontFamily: 'SF Pro Display',
                                              package:
                                                  'whitelableapp_components_library_zjscap',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .textPrimary,
                                              fontSize: 14.0,
                                              letterSpacing: 2.0,
                                              fontWeight: FontWeight.w500,
                                            ),
                                      ),
                                      collapsed: Container(),
                                      expanded: Builder(
                                        builder: (context) {
                                          final subcategory = getJsonField(
                                            categoryItem,
                                            r'''$.items''',
                                          ).toList();

                                          return ListView.builder(
                                            padding: EdgeInsets.zero,
                                            shrinkWrap: true,
                                            scrollDirection: Axis.vertical,
                                            itemCount: subcategory.length,
                                            itemBuilder:
                                                (context, subcategoryIndex) {
                                              final subcategoryItem =
                                                  subcategory[subcategoryIndex];
                                              return Container(
                                                child: wrapWithModel(
                                                  model: _model
                                                      .listItemCheckboxModels
                                                      .getModel(
                                                    getJsonField(
                                                      subcategoryItem,
                                                      r'''$.label''',
                                                    ).toString(),
                                                    subcategoryIndex,
                                                  ),
                                                  updateCallback: () =>
                                                      safeSetState(() {}),
                                                  child: ListItemCheckboxWidget(
                                                    key: Key(
                                                      'Keyarq_${getJsonField(
                                                        subcategoryItem,
                                                        r'''$.label''',
                                                      ).toString()}',
                                                    ),
                                                    listItem: getJsonField(
                                                      subcategoryItem,
                                                      r'''$.value''',
                                                    ).toString(),
                                                    checkboxInitialValue: false,
                                                    checkedColor:
                                                        Color(0xFF6DAAFB),
                                                    checkboxBorderColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .grey200,
                                                    textColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .textPrimary,
                                                    textFontSize: 14,
                                                    showDivider: true,
                                                    hasSubtext: false,
                                                    onToggledOn: () async {
                                                      await widget.onToggledOn
                                                          ?.call();
                                                      _model.addToSelectedFilters(
                                                          _model
                                                              .listItemCheckboxModels
                                                              .getValueForKey(
                                                                getJsonField(
                                                                  subcategoryItem,
                                                                  r'''$[0].value''',
                                                                ).toString(),
                                                                (m) => m
                                                                    .checkboxValue,
                                                              )!
                                                              .toString());
                                                      safeSetState(() {});
                                                    },
                                                    onToggledOff: () async {
                                                      await widget.onToggledOff
                                                          ?.call();
                                                    },
                                                  ),
                                                ),
                                              );
                                            },
                                          );
                                        },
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
                                        iconColor: FlutterFlowTheme.of(context)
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
                    ),
                  ),
                ].divide(SizedBox(height: 8.0)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
