import '/buttons/button/primary_button/primary_button_widget.dart';
import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/list_items/list_item_radiobutton/list_item_radiobutton_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'saved_meals_custom_filter_model.dart';
export 'saved_meals_custom_filter_model.dart';

class SavedMealsCustomFilterWidget extends StatefulWidget {
  const SavedMealsCustomFilterWidget({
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
    required this.buttonFontSize,
    this.sortOptions,
    bool? showSecondaryButton,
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
  final int? buttonFontSize;
  final List<String>? sortOptions;
  final bool showSecondaryButton;

  @override
  State<SavedMealsCustomFilterWidget> createState() =>
      _SavedMealsCustomFilterWidgetState();
}

class _SavedMealsCustomFilterWidgetState
    extends State<SavedMealsCustomFilterWidget> {
  late SavedMealsCustomFilterModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SavedMealsCustomFilterModel());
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
                                    buttonFontSize:
                                        widget!.buttonFontSize?.toDouble(),
                                    buttonWidth: widget!.buttonWidth,
                                    buttonHeight: widget!.buttonHeight,
                                    hasIcon: false,
                                    buttonColor: FlutterFlowTheme.of(context)
                                        .buttonSecondary,
                                    borderColor: FlutterFlowTheme.of(context)
                                        .buttonSecondary,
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
                                  buttonFontSize:
                                      widget!.buttonFontSize?.toDouble(),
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
                          final option = widget!.sortOptions?.toList() ?? [];

                          return ListView.builder(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            scrollDirection: Axis.vertical,
                            itemCount: option.length,
                            itemBuilder: (context, optionIndex) {
                              final optionItem = option[optionIndex];
                              return Container(
                                child: wrapWithModel(
                                  model:
                                      _model.listItemRadiobuttonModels.getModel(
                                    optionIndex.toString(),
                                    optionIndex,
                                  ),
                                  updateCallback: () => safeSetState(() {}),
                                  child: ListItemRadiobuttonWidget(
                                    key: Key(
                                      'Keyg4s_${optionIndex.toString()}',
                                    ),
                                    selectedRadiobuttonInnerCircle:
                                        FlutterFlowTheme.of(context)
                                            .buttonPrimary1,
                                    selectedRadiobuttonBorderColor:
                                        FlutterFlowTheme.of(context)
                                            .buttonPrimary1,
                                    labeltextColor: FlutterFlowTheme.of(context)
                                        .textPrimary,
                                    labeltextFontSize: 14,
                                    showDivider: false,
                                    selectedFilterOption:
                                        _model.selectedFilterOption,
                                    optionLabel: optionItem,
                                    defaultRadiobuttonBorderColor:
                                        FlutterFlowTheme.of(context)
                                            .strokeSecondary,
                                    onSelectOption: () async {
                                      if (optionItem ==
                                          _model.selectedFilterOption) {
                                        _model.selectedFilterOption = '';
                                        safeSetState(() {});
                                      } else {
                                        _model.selectedFilterOption =
                                            optionItem;
                                        safeSetState(() {});
                                      }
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
