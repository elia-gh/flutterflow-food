import '/buttons/button_round/secondary_button_round/secondary_button_round_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/progress_bar/stepper_progress_bar/stepper_progress_bar_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'stepper_progress_header_model.dart';
export 'stepper_progress_header_model.dart';

class StepperProgressHeaderWidget extends StatefulWidget {
  const StepperProgressHeaderWidget({
    super.key,
    bool? showLeftButton,
    bool? showRightButton,
    bool? showHeaderText,
    bool? showSubtext,
    this.headerText,
    this.subtext,
    this.headerTextFontSize,
    this.headerTextFontColor,
    this.subtextFontSize,
    this.subtextFontColor,
    this.leftButtonIcon,
    this.rightButtonIcon,
    this.buttonsSize,
    this.buttonsBorderColor,
    this.leftButtonAction,
    this.rightButtonAction,
    bool? isLeftButtonDisabled,
    bool? isRightButtonDisabled,
    this.stepperStepCount,
    this.stepperCurrentStep,
    this.stepperActiveGradientColor1,
    this.stepperActiveGradientColor2,
    this.stepperInactiveColor,
    this.stepperWidth,
    this.stepperHeight,
    this.stepperBorderRadius,
  })  : this.showLeftButton = showLeftButton ?? false,
        this.showRightButton = showRightButton ?? false,
        this.showHeaderText = showHeaderText ?? false,
        this.showSubtext = showSubtext ?? false,
        this.isLeftButtonDisabled = isLeftButtonDisabled ?? false,
        this.isRightButtonDisabled = isRightButtonDisabled ?? false;

  final bool showLeftButton;
  final bool showRightButton;
  final bool showHeaderText;
  final bool showSubtext;
  final String? headerText;
  final String? subtext;
  final double? headerTextFontSize;
  final Color? headerTextFontColor;
  final double? subtextFontSize;
  final Color? subtextFontColor;
  final Widget? leftButtonIcon;
  final Widget? rightButtonIcon;
  final double? buttonsSize;
  final Color? buttonsBorderColor;
  final Future Function()? leftButtonAction;
  final Future Function()? rightButtonAction;
  final bool isLeftButtonDisabled;
  final bool isRightButtonDisabled;
  final int? stepperStepCount;
  final int? stepperCurrentStep;
  final Color? stepperActiveGradientColor1;
  final Color? stepperActiveGradientColor2;
  final Color? stepperInactiveColor;
  final double? stepperWidth;
  final double? stepperHeight;
  final double? stepperBorderRadius;

  @override
  State<StepperProgressHeaderWidget> createState() =>
      _StepperProgressHeaderWidgetState();
}

class _StepperProgressHeaderWidgetState
    extends State<StepperProgressHeaderWidget> {
  late StepperProgressHeaderModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StepperProgressHeaderModel());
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
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget!.showLeftButton)
                wrapWithModel(
                  model: _model.secondaryButtonRoundModel1,
                  updateCallback: () => safeSetState(() {}),
                  updateOnChange: true,
                  child: SecondaryButtonRoundWidget(
                    buttonWidth: valueOrDefault<double>(
                      widget!.buttonsSize,
                      40.0,
                    ),
                    buttonHeight: widget!.buttonsSize,
                    isDisabled: widget!.isLeftButtonDisabled,
                    buttonBorderColor: widget!.buttonsBorderColor,
                    icon: widget!.leftButtonIcon!,
                    innerCircleColor:
                        FlutterFlowTheme.of(context).buttonSecondaryDefault,
                    innerCircleBorderColor:
                        FlutterFlowTheme.of(context).strokeButtonSecondary,
                    innerCircleShadow:
                        FlutterFlowTheme.of(context).dropShadowS2,
                    onTap: () async {
                      await widget.leftButtonAction?.call();
                    },
                  ),
                ),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                  ),
                  child: Align(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: wrapWithModel(
                      model: _model.stepperProgressBarModel,
                      updateCallback: () => safeSetState(() {}),
                      updateOnChange: true,
                      child: StepperProgressBarWidget(
                        stepCount: widget!.stepperStepCount,
                        currentStep: widget!.stepperCurrentStep,
                        activeGradientColor1:
                            widget!.stepperActiveGradientColor1,
                        activeGradientColor2:
                            widget!.stepperActiveGradientColor2,
                        inactiveColor: widget!.stepperInactiveColor,
                        width: widget!.stepperWidth,
                        height: widget!.stepperHeight,
                        borderRadius: widget!.stepperBorderRadius,
                      ),
                    ),
                  ),
                ),
              ),
              if (widget!.showRightButton)
                wrapWithModel(
                  model: _model.secondaryButtonRoundModel2,
                  updateCallback: () => safeSetState(() {}),
                  updateOnChange: true,
                  child: SecondaryButtonRoundWidget(
                    buttonWidth: widget!.buttonsSize,
                    buttonHeight: widget!.buttonsSize,
                    isDisabled: widget!.isRightButtonDisabled,
                    buttonBorderColor: widget!.buttonsBorderColor,
                    icon: widget!.rightButtonIcon!,
                    innerCircleColor:
                        FlutterFlowTheme.of(context).buttonSecondaryDefault,
                    innerCircleBorderColor:
                        FlutterFlowTheme.of(context).strokeButtonSecondary,
                    innerCircleShadow:
                        FlutterFlowTheme.of(context).dropShadowS2,
                    onTap: () async {
                      await widget.rightButtonAction?.call();
                    },
                  ),
                ),
            ].divide(SizedBox(width: 4.0)),
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                if (widget!.showHeaderText)
                  Text(
                    valueOrDefault<String>(
                      widget!.headerText,
                      'header',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: widget!.headerTextFontColor,
                          fontSize: widget!.headerTextFontSize,
                          letterSpacing: 0.0,
                        ),
                  ),
                if (widget!.showSubtext)
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 4.0, 0.0, 0.0),
                    child: Text(
                      valueOrDefault<String>(
                        widget!.subtext,
                        'subtext',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: widget!.subtextFontColor,
                            fontSize: widget!.subtextFontSize,
                            letterSpacing: 0.0,
                          ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
