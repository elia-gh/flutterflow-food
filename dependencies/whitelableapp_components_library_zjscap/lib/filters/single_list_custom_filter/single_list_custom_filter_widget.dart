import '/buttons/button/primary_button/primary_button_widget.dart';
import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/list_items/list_item_checkbox/list_item_checkbox_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'single_list_custom_filter_model.dart';
export 'single_list_custom_filter_model.dart';

class SingleListCustomFilterWidget extends StatefulWidget {
  const SingleListCustomFilterWidget({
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
    required this.filterData,
    bool? showSecondaryButton,
    this.onToggledOn,
    this.onToggledOff,
  }) : this.showSecondaryButton = showSecondaryButton ?? false;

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
  final double? buttonFontSize;
  final List<dynamic>? filterData;
  final bool showSecondaryButton;
  final Future Function()? onToggledOn;
  final Future Function()? onToggledOff;

  @override
  State<SingleListCustomFilterWidget> createState() =>
      _SingleListCustomFilterWidgetState();
}

class _SingleListCustomFilterWidgetState
    extends State<SingleListCustomFilterWidget> {
  late SingleListCustomFilterModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SingleListCustomFilterModel());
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
        Container(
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
                              if (widget!.showSecondaryButton)
                                wrapWithModel(
                                  model: _model.secondaryButtonModel,
                                  updateCallback: () => safeSetState(() {}),
                                  child: SecondaryButtonWidget(
                                    buttonName: widget!.secondaryButtonName,
                                    isDisabled:
                                        widget!.secondaryButtonIsDisabled,
                                    buttonFontSize: widget!.buttonFontSize,
                                    buttonWidth: valueOrDefault<double>(
                                      widget!.buttonWidth,
                                      58.0,
                                    ),
                                    buttonHeight: valueOrDefault<double>(
                                      widget!.buttonHeight,
                                      28.0,
                                    ),
                                    hasIcon: false,
                                    buttonColor: FlutterFlowTheme.of(context)
                                        .buttonSecondaryDefault,
                                    borderColor: FlutterFlowTheme.of(context)
                                        .strokeButtonSecondary,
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
                                  buttonWidth: widget!.buttonWidth,
                                  buttonHeight: widget!.buttonHeight,
                                  buttonName: widget!.primaryButtonName,
                                  isDisabled: widget!.primaryButtonIsDisabled,
                                  buttonFontSize: widget!.buttonFontSize,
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
                      Builder(
                        builder: (context) {
                          final items = widget!.filterData!.toList();

                          return ListView.builder(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            scrollDirection: Axis.vertical,
                            itemCount: items.length,
                            itemBuilder: (context, itemsIndex) {
                              final itemsItem = items[itemsIndex];
                              return Container(
                                child: wrapWithModel(
                                  model: _model.listItemCheckboxModels.getModel(
                                    getJsonField(
                                      itemsItem,
                                      r'''$.label''',
                                    ).toString(),
                                    itemsIndex,
                                  ),
                                  updateCallback: () => safeSetState(() {}),
                                  child: ListItemCheckboxWidget(
                                    key: Key(
                                      'Keyyit_${getJsonField(
                                        itemsItem,
                                        r'''$.label''',
                                      ).toString()}',
                                    ),
                                    listItem: getJsonField(
                                      itemsItem,
                                      r'''$.label''',
                                    ).toString(),
                                    checkboxInitialValue: getJsonField(
                                      itemsItem,
                                      r'''$.isChecked''',
                                    ),
                                    checkedColor: FlutterFlowTheme.of(context)
                                        .buttonPrimaryDefault2,
                                    checkboxBorderColor:
                                        FlutterFlowTheme.of(context)
                                            .checkboxStroke,
                                    textColor: FlutterFlowTheme.of(context)
                                        .textPrimary,
                                    textFontSize: 14,
                                    showDivider: true,
                                    subtext: '',
                                    subtextSize: 16.0,
                                    subtextColor: FlutterFlowTheme.of(context)
                                        .textSecondary,
                                    hasSubtext: false,
                                    onToggledOn: () async {
                                      await widget.onToggledOn?.call();
                                    },
                                    onToggledOff: () async {
                                      await widget.onToggledOff?.call();
                                    },
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ].divide(SizedBox(height: 25.0)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
