import '/buttons/button/primary_button_copy/primary_button_copy_widget.dart';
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
import 'education_filter_model.dart';
export 'education_filter_model.dart';

class EducationFilterWidget extends StatefulWidget {
  const EducationFilterWidget({
    super.key,
    required this.filterName,
    required this.primaryButtonName,
    required this.primaryButtonIsDisabled,
    required this.primaryButtonAction,
    required this.showPrimaryButton,
    required this.secondaryButtonName,
    required this.secondaryButtonIsDisabled,
    required this.secondaryButtonAction,
    this.buttonWidth,
    this.buttonHeight,
    this.buttonFontSize,
    this.showSecondaryButton,
    this.onToggledOn,
    this.onToggledOff,
    this.descriptions,
    this.label,
  });

  final String? filterName;
  final String? primaryButtonName;
  final bool? primaryButtonIsDisabled;
  final Future Function()? primaryButtonAction;
  final bool? showPrimaryButton;
  final String? secondaryButtonName;
  final bool? secondaryButtonIsDisabled;
  final Future Function()? secondaryButtonAction;
  final double? buttonWidth;
  final double? buttonHeight;
  final int? buttonFontSize;
  final bool? showSecondaryButton;
  final Future Function()? onToggledOn;
  final Future Function()? onToggledOff;
  final List<dynamic>? descriptions;
  final List<dynamic>? label;

  @override
  State<EducationFilterWidget> createState() => _EducationFilterWidgetState();
}

class _EducationFilterWidgetState extends State<EducationFilterWidget> {
  late EducationFilterModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EducationFilterModel());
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
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  borderRadius: BorderRadius.circular(50.0),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.0),
                topRight: Radius.circular(16.0),
              ),
            ),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 24.0, 16.0, 24.0),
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
                        children: [
                          if (widget!.showSecondaryButton ?? true)
                            wrapWithModel(
                              model: _model.secondaryButtonModel,
                              updateCallback: () => safeSetState(() {}),
                              child: SecondaryButtonWidget(
                                buttonName: widget!.secondaryButtonName,
                                isDisabled: widget!.secondaryButtonIsDisabled,
                                buttonFontSize:
                                    widget!.buttonFontSize?.toDouble(),
                                buttonWidth: widget!.buttonWidth,
                                buttonHeight: widget!.buttonHeight,
                                onTap: () async {
                                  await widget.secondaryButtonAction?.call();
                                },
                              ),
                            ),
                          wrapWithModel(
                            model: _model.primaryButtonCopyModel,
                            updateCallback: () => safeSetState(() {}),
                            child: PrimaryButtonCopyWidget(
                              buttonWidth: widget!.buttonWidth,
                              buttonHeight: widget!.buttonHeight,
                              buttonName: widget!.primaryButtonName,
                              isDisabled: widget!.primaryButtonIsDisabled,
                              buttonFontSize: widget!.buttonFontSize,
                              onTap: () async {
                                await widget.primaryButtonAction?.call();
                              },
                            ),
                          ),
                        ].divide(SizedBox(width: 6.0)),
                      ),
                    ],
                  ),
                  Expanded(
                    child: Builder(
                      builder: (context) {
                        final educationCategoryRow =
                            widget!.descriptions?.toList() ?? [];

                        return SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: List.generate(educationCategoryRow.length,
                                (educationCategoryRowIndex) {
                              final educationCategoryRowItem =
                                  educationCategoryRow[
                                      educationCategoryRowIndex];
                              return Container(
                                child: Container(
                                  width: double.infinity,
                                  color: Color(0x00000000),
                                  child: ExpandableNotifier(
                                    initialExpanded: true,
                                    child: ExpandablePanel(
                                      header: Text(
                                        getJsonField(
                                          educationCategoryRowItem,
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
                                              letterSpacing: 1.0,
                                              fontWeight: FontWeight.w500,
                                              lineHeight: 2.0,
                                            ),
                                      ),
                                      collapsed: Container(),
                                      expanded: Builder(
                                        builder: (context) {
                                          final educationListItemRow =
                                              widget!.label
                                                      ?.where((e) =>
                                                          getJsonField(
                                                            e,
                                                            r'''$.categoryId''',
                                                          ) ==
                                                          getJsonField(
                                                            educationCategoryRowItem,
                                                            r'''$.id''',
                                                          ))
                                                      .toList()
                                                      ?.toList() ??
                                                  [];

                                          return ListView.builder(
                                            padding: EdgeInsets.zero,
                                            primary: false,
                                            shrinkWrap: true,
                                            scrollDirection: Axis.vertical,
                                            itemCount:
                                                educationListItemRow.length,
                                            itemBuilder: (context,
                                                educationListItemRowIndex) {
                                              final educationListItemRowItem =
                                                  educationListItemRow[
                                                      educationListItemRowIndex];
                                              return Container(
                                                child: wrapWithModel(
                                                  model: _model
                                                      .listItemCheckboxModels
                                                      .getModel(
                                                    getJsonField(
                                                      educationListItemRowItem,
                                                      r'''$.id''',
                                                    ).toString(),
                                                    educationListItemRowIndex,
                                                  ),
                                                  updateCallback: () =>
                                                      safeSetState(() {}),
                                                  child: ListItemCheckboxWidget(
                                                    key: Key(
                                                      'Key7e0_${getJsonField(
                                                        educationListItemRowItem,
                                                        r'''$.id''',
                                                      ).toString()}',
                                                    ),
                                                    listItem: getJsonField(
                                                      educationListItemRowItem,
                                                      r'''$.label''',
                                                    ).toString(),
                                                    checkboxInitialValue:
                                                        getJsonField(
                                                      educationListItemRowItem,
                                                      r'''$.isChecked''',
                                                    ),
                                                    checkedColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .buttonPrimary2,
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
                                                    onToggledOn: () async {
                                                      await widget.onToggledOn
                                                          ?.call();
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
                                        iconColor: FlutterFlowTheme.of(context)
                                            .iconSecondaryColor,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }).divide(SizedBox(height: 16.0)),
                          ),
                        );
                      },
                    ),
                  ),
                ].divide(SizedBox(height: 16.0)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
