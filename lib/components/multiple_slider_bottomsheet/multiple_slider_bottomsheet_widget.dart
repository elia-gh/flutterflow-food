import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:whitelableapp_components_library_zjscap/buttons/button/primary_button/primary_button_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/buttons/button/secondary_button/secondary_button_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'multiple_slider_bottomsheet_model.dart';
export 'multiple_slider_bottomsheet_model.dart';

class MultipleSliderBottomsheetWidget extends StatefulWidget {
  const MultipleSliderBottomsheetWidget({
    super.key,
    double? containerRadius,
    double? containerInnerPadding,
    double? labelFontSize,
    required this.containerLabel,
    double? buttonWidth,
    required this.buttonLabel,
    double? buttonHeight,
    this.onTapSaveAction,
    this.onTapResetAction,
  })  : this.containerRadius = containerRadius ?? 12.0,
        this.containerInnerPadding = containerInnerPadding ?? 16.0,
        this.labelFontSize = labelFontSize ?? 12.0,
        this.buttonWidth = buttonWidth ?? 100.0,
        this.buttonHeight = buttonHeight ?? 30.0;

  final double containerRadius;
  final double containerInnerPadding;
  final double labelFontSize;
  final String? containerLabel;
  final double buttonWidth;
  final String? buttonLabel;
  final double buttonHeight;
  final Future Function()? onTapSaveAction;
  final Future Function()? onTapResetAction;

  @override
  State<MultipleSliderBottomsheetWidget> createState() =>
      _MultipleSliderBottomsheetWidgetState();
}

class _MultipleSliderBottomsheetWidgetState
    extends State<MultipleSliderBottomsheetWidget> {
  late MultipleSliderBottomsheetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MultipleSliderBottomsheetModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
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
                  borderRadius: BorderRadius.circular(50.0),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 10.0),
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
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
                topLeft: Radius.circular(valueOrDefault<double>(
                  widget.containerRadius,
                  0.0,
                )),
                topRight: Radius.circular(valueOrDefault<double>(
                  widget.containerRadius,
                  0.0,
                )),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(valueOrDefault<double>(
                widget.containerInnerPadding,
                0.0,
              )),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 16.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          child: Text(
                            valueOrDefault<String>(
                              widget.containerLabel,
                              'Label',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  fontSize: widget.labelFontSize,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            whitelableapp_components_library_zjscap_util
                                .wrapWithModel(
                              model: _model.secondaryButtonModel,
                              updateCallback: () => safeSetState(() {}),
                              child: whitelableapp_components_library_zjscap
                                  .SecondaryButtonWidget(
                                buttonName: 'Reset',
                                isDisabled: false,
                                buttonFontSize: 14.0,
                                buttonWidth: widget.buttonWidth,
                                buttonHeight: widget.buttonHeight,
                                onTap: () async {
                                  await widget.onTapResetAction?.call();
                                },
                              ),
                            ),
                            whitelableapp_components_library_zjscap_util
                                .wrapWithModel(
                              model: _model.primaryButtonModel,
                              updateCallback: () => safeSetState(() {}),
                              child: whitelableapp_components_library_zjscap
                                  .PrimaryButtonWidget(
                                buttonWidth: widget.buttonWidth,
                                buttonHeight: widget.buttonHeight,
                                buttonName: widget.buttonLabel,
                                isDisabled: false,
                                buttonFontSize: 14.0,
                                onTap: () async {
                                  await widget.onTapSaveAction?.call();
                                },
                              ),
                            ),
                          ].divide(SizedBox(width: 8.0)),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    height: 100.0,
                    child: custom_widgets.CustomSlider(
                      width: double.infinity,
                      height: 100.0,
                      title: 'Carbohydrates',
                      subtitle: '300-345g',
                      rightTitle: '2000 kcal',
                      initialValue: 100.0,
                      maxValue: 2000.0,
                      isSubtitleVisible: true,
                      onChanged: (val) async {},
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    height: 100.0,
                    child: custom_widgets.CustomSlider(
                      width: double.infinity,
                      height: 100.0,
                      title: 'Fat',
                      subtitle: '130-140g',
                      rightTitle: '25-30%',
                      initialValue: 400.0,
                      maxValue: 1000.0,
                      isSubtitleVisible: true,
                      onChanged: (val) async {},
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    height: 100.0,
                    child: custom_widgets.CustomSlider(
                      width: double.infinity,
                      height: 100.0,
                      title: 'Protein',
                      subtitle: '87-95g',
                      rightTitle: '25-30%',
                      initialValue: 49.0,
                      maxValue: 200.0,
                      isSubtitleVisible: true,
                      onChanged: (val) async {},
                    ),
                  ),
                ].addToEnd(SizedBox(height: 24.0)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
