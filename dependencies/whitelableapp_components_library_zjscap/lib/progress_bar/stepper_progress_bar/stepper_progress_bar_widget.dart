import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'stepper_progress_bar_model.dart';
export 'stepper_progress_bar_model.dart';

class StepperProgressBarWidget extends StatefulWidget {
  const StepperProgressBarWidget({
    super.key,
    this.stepCount,
    this.currentStep,
    this.activeGradientColor1,
    this.activeGradientColor2,
    this.inactiveColor,
    this.width,
    this.height,
    this.borderRadius,
    this.barOpacity,
  });

  final int? stepCount;
  final int? currentStep;
  final Color? activeGradientColor1;
  final Color? activeGradientColor2;
  final Color? inactiveColor;
  final double? width;
  final double? height;
  final double? borderRadius;
  final double? barOpacity;

  @override
  State<StepperProgressBarWidget> createState() =>
      _StepperProgressBarWidgetState();
}

class _StepperProgressBarWidgetState extends State<StepperProgressBarWidget> {
  late StepperProgressBarModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StepperProgressBarModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      while (_model.stepsList.length < widget!.stepCount!) {
        _model.loopIncrement = _model.loopIncrement! + 1;
        _model.addToStepsList(_model.loopIncrement!);
        safeSetState(() {});
      }
    });
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(valueOrDefault<double>(
        widget!.borderRadius,
        0.0,
      )),
      child: Container(
        width: widget!.width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(valueOrDefault<double>(
            widget!.borderRadius,
            0.0,
          )),
        ),
        child: Builder(
          builder: (context) {
            final steps = _model.stepsList.toList();

            return Row(
              mainAxisSize: MainAxisSize.max,
              children: List.generate(steps.length, (stepsIndex) {
                final stepsItem = steps[stepsIndex];
                return Opacity(
                  opacity: widget!.barOpacity != null
                      ? widget!.barOpacity!
                      : (widget!.currentStep! > stepsItem ? 0.3 : 1.0),
                  child: Container(
                    width: ((widget!.width!) - ((widget!.stepCount!) - 1)) /
                        (widget!.stepCount!),
                    height: widget!.height,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          valueOrDefault<Color>(
                            widget!.currentStep! >= (stepsIndex + 1)
                                ? widget!.activeGradientColor1
                                : widget!.inactiveColor,
                            FlutterFlowTheme.of(context).buttonPrimary1,
                          ),
                          valueOrDefault<Color>(
                            widget!.currentStep! >= (stepsIndex + 1)
                                ? widget!.activeGradientColor2
                                : widget!.inactiveColor,
                            FlutterFlowTheme.of(context).buttonPrimary2,
                          )
                        ],
                        stops: [0.0, 1.0],
                        begin: AlignmentDirectional(0.0, 1.0),
                        end: AlignmentDirectional(0, -1.0),
                      ),
                      border: Border.all(
                        color: Color(0x19FFFFFF),
                        width: 1.0,
                      ),
                    ),
                  ),
                );
              }).divide(SizedBox(width: 1.0)),
            );
          },
        ),
      ),
    );
  }
}
