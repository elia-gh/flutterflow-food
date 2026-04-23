import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:whitelableapp_components_library_zjscap/buttons/button/primary_button/primary_button_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'single_slider_bottomsheet_model.dart';
export 'single_slider_bottomsheet_model.dart';

class SingleSliderBottomsheetWidget extends StatefulWidget {
  const SingleSliderBottomsheetWidget({
    super.key,
    double? containerRadius,
    double? containerInnerPadding,
    double? labelFontSize,
    this.containerLabel,
    double? buttonWidth,
    required this.buttonLabel,
    double? buttonHeight,
    this.onTapSaveAction,
    this.title,
    this.subtitle,
    this.rightTitle,
    this.initialValue,
    this.maxValue,
    this.onChanged,
    bool? isSubtitleVisible,
    this.dividerLabel,
  })  : this.containerRadius = containerRadius ?? 12.0,
        this.containerInnerPadding = containerInnerPadding ?? 16.0,
        this.labelFontSize = labelFontSize ?? 12.0,
        this.buttonWidth = buttonWidth ?? 100.0,
        this.buttonHeight = buttonHeight ?? 30.0,
        this.isSubtitleVisible = isSubtitleVisible ?? true;

  final double containerRadius;
  final double containerInnerPadding;
  final double labelFontSize;
  final String? containerLabel;
  final double buttonWidth;
  final String? buttonLabel;
  final double buttonHeight;
  final Future Function()? onTapSaveAction;
  final String? title;
  final String? subtitle;
  final String? rightTitle;
  final double? initialValue;
  final double? maxValue;
  final Future Function()? onChanged;
  final bool isSubtitleVisible;
  final String? dividerLabel;

  @override
  State<SingleSliderBottomsheetWidget> createState() =>
      _SingleSliderBottomsheetWidgetState();
}

class _SingleSliderBottomsheetWidgetState
    extends State<SingleSliderBottomsheetWidget> {
  late SingleSliderBottomsheetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SingleSliderBottomsheetModel());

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
        Container(
          width: double.infinity,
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
                16.0,
              )),
              topRight: Radius.circular(valueOrDefault<double>(
                widget.containerRadius,
                16.0,
              )),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(valueOrDefault<double>(
              widget.containerInnerPadding,
              16.0,
            )),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 16.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Expanded(
                        child: Text(
                          valueOrDefault<String>(
                            widget.containerLabel,
                            'Water Settings',
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    fontSize: widget.labelFontSize,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                  ),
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
                    ],
                  ),
                ),
                if (widget.dividerLabel != null && widget.dividerLabel != ''
                    ? true
                    : false)
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 24.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 90.0,
                          child: Divider(
                            thickness: 1.0,
                            color: FlutterFlowTheme.of(context).strokeSecondary,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            valueOrDefault<String>(
                              widget.dividerLabel,
                              'or set up manually',
                            ),
                            textAlign: TextAlign.center,
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  color: FlutterFlowTheme.of(context)
                                      .textSecondary,
                                  fontSize: valueOrDefault<double>(
                                    widget.labelFontSize,
                                    14.0,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ),
                        SizedBox(
                          width: 90.0,
                          child: Divider(
                            thickness: 1.0,
                            color: FlutterFlowTheme.of(context).strokeSecondary,
                          ),
                        ),
                      ].divide(SizedBox(width: 12.0)),
                    ),
                  ),
                Container(
                  width: double.infinity,
                  height: 200.0,
                  child: custom_widgets.CustomSlider(
                    width: double.infinity,
                    height: 200.0,
                    title: widget.title!,
                    subtitle: widget.subtitle!,
                    rightTitle: widget.rightTitle!,
                    initialValue: widget.initialValue!,
                    maxValue: widget.maxValue!,
                    isSubtitleVisible: widget.isSubtitleVisible,
                    onChanged: (val) async {
                      await widget.onChanged?.call();
                    },
                  ),
                ),
              ].addToEnd(SizedBox(height: 24.0)),
            ),
          ),
        ),
      ],
    );
  }
}
