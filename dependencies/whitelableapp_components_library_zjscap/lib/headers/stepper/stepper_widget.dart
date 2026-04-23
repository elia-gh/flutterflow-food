import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'stepper_model.dart';
export 'stepper_model.dart';

class StepperWidget extends StatefulWidget {
  const StepperWidget({
    super.key,
    int? activeTab,
    this.startColor,
    this.endColor,
    this.iconLeft,
    this.iconRight,
    this.leftButtonAction,
    this.rightButtonAction,
  }) : this.activeTab = activeTab ?? 1;

  final int activeTab;
  final Color? startColor;
  final Color? endColor;
  final Widget? iconLeft;
  final Widget? iconRight;
  final Future Function()? leftButtonAction;
  final Future Function()? rightButtonAction;

  @override
  State<StepperWidget> createState() => _StepperWidgetState();
}

class _StepperWidgetState extends State<StepperWidget> {
  late StepperModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StepperModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        wrapWithModel(
          model: _model.iconButtonModel1,
          updateCallback: () => safeSetState(() {}),
          child: IconButtonWidget(
            buttonDiameter: 44.0,
            borderColor: FlutterFlowTheme.of(context).strokeSecondary,
            innerPadding: 4.0,
            buttonColor: FlutterFlowTheme.of(context).secondaryBackground,
            isGradient: false,
            buttonIcon: widget!.iconLeft,
            isDisabled: false,
            onTapAction: () async {
              await widget.leftButtonAction?.call();
            },
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Opacity(
              opacity: widget!.activeTab > 0 ? 0.3 : 1.0,
              child: Container(
                width: 55.0,
                height: 12.0,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      widget!.activeTab == 0
                          ? valueOrDefault<Color>(
                              widget!.startColor,
                              FlutterFlowTheme.of(context).buttonPrimary1,
                            )
                          : FlutterFlowTheme.of(context).strokeSecondary,
                      widget!.activeTab == 0
                          ? valueOrDefault<Color>(
                              widget!.startColor,
                              FlutterFlowTheme.of(context).buttonPrimary2,
                            )
                          : FlutterFlowTheme.of(context).strokeSecondary
                    ],
                    stops: [0.0, 1.0],
                    begin: AlignmentDirectional(0.0, -1.0),
                    end: AlignmentDirectional(0, 1.0),
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(100.0),
                    bottomLeft: Radius.circular(100.0),
                  ),
                ),
              ),
            ),
            Opacity(
              opacity: widget!.activeTab > 1 ? 0.3 : 1.0,
              child: Container(
                width: 55.0,
                height: 12.0,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      widget!.activeTab == 1
                          ? valueOrDefault<Color>(
                              widget!.startColor,
                              FlutterFlowTheme.of(context).buttonPrimary1,
                            )
                          : FlutterFlowTheme.of(context).strokeSecondary,
                      widget!.activeTab == 1
                          ? valueOrDefault<Color>(
                              widget!.startColor,
                              FlutterFlowTheme.of(context).buttonPrimary2,
                            )
                          : FlutterFlowTheme.of(context).strokeSecondary
                    ],
                    stops: [0.0, 1.0],
                    begin: AlignmentDirectional(0.0, -1.0),
                    end: AlignmentDirectional(0, 1.0),
                  ),
                  borderRadius: BorderRadius.only(),
                ),
              ),
            ),
            Opacity(
              opacity: widget!.activeTab > 2 ? 0.3 : 1.0,
              child: Container(
                width: 55.0,
                height: 12.0,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      widget!.activeTab == 2
                          ? valueOrDefault<Color>(
                              widget!.startColor,
                              FlutterFlowTheme.of(context).buttonPrimary1,
                            )
                          : FlutterFlowTheme.of(context).strokeSecondary,
                      widget!.activeTab == 2
                          ? valueOrDefault<Color>(
                              widget!.startColor,
                              FlutterFlowTheme.of(context).buttonPrimary2,
                            )
                          : FlutterFlowTheme.of(context).strokeSecondary
                    ],
                    stops: [0.0, 1.0],
                    begin: AlignmentDirectional(0.0, -1.0),
                    end: AlignmentDirectional(0, 1.0),
                  ),
                  borderRadius: BorderRadius.only(),
                ),
              ),
            ),
            Container(
              width: 55.0,
              height: 12.0,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    widget!.activeTab == 3
                        ? valueOrDefault<Color>(
                            widget!.startColor,
                            FlutterFlowTheme.of(context).buttonPrimary1,
                          )
                        : FlutterFlowTheme.of(context).strokeSecondary,
                    widget!.activeTab == 3
                        ? valueOrDefault<Color>(
                            widget!.startColor,
                            FlutterFlowTheme.of(context).buttonPrimary2,
                          )
                        : FlutterFlowTheme.of(context).strokeSecondary
                  ],
                  stops: [0.0, 1.0],
                  begin: AlignmentDirectional(0.0, -1.0),
                  end: AlignmentDirectional(0, 1.0),
                ),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(100.0),
                  bottomRight: Radius.circular(100.0),
                ),
              ),
            ),
          ].divide(SizedBox(width: 1.0)),
        ),
        wrapWithModel(
          model: _model.iconButtonModel2,
          updateCallback: () => safeSetState(() {}),
          child: IconButtonWidget(
            buttonDiameter: 44.0,
            borderColor: FlutterFlowTheme.of(context).strokeSecondary,
            innerPadding: 4.0,
            buttonColor: FlutterFlowTheme.of(context).secondaryBackground,
            isGradient: false,
            buttonIcon: widget!.iconRight,
            isDisabled: false,
            onTapAction: () async {
              await widget.rightButtonAction?.call();
            },
          ),
        ),
      ],
    );
  }
}
