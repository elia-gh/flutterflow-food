import '/buttons/button/primary_button/primary_button_widget.dart';
import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pop_up_dark/pop_up_button_indicator_light/pop_up_button_indicator_light_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'popup_light_confirmation_dialog_dynamic_model.dart';
export 'popup_light_confirmation_dialog_dynamic_model.dart';

class PopupLightConfirmationDialogDynamicWidget extends StatefulWidget {
  const PopupLightConfirmationDialogDynamicWidget({
    super.key,
    String? warningLabel,
    String? warningSubLabel,
    required this.button1Action,
    required this.button2Action,
    this.secondaryButtonName,
    this.primaryButtonName,
    this.innerCircleColor,
    this.innerlCircleBorderColor,
    this.popUpIcon,
  })  : this.warningLabel = warningLabel ?? 'Label',
        this.warningSubLabel = warningSubLabel ?? 'labelText2';

  final String warningLabel;
  final String warningSubLabel;
  final Future Function()? button1Action;
  final Future Function()? button2Action;
  final String? secondaryButtonName;
  final String? primaryButtonName;
  final Color? innerCircleColor;
  final Color? innerlCircleBorderColor;
  final Widget? popUpIcon;

  @override
  State<PopupLightConfirmationDialogDynamicWidget> createState() =>
      _PopupLightConfirmationDialogDynamicWidgetState();
}

class _PopupLightConfirmationDialogDynamicWidgetState
    extends State<PopupLightConfirmationDialogDynamicWidget> {
  late PopupLightConfirmationDialogDynamicModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model =
        createModel(context, () => PopupLightConfirmationDialogDynamicModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 343.0,
      height: 272.0,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: 4.0,
            color: FlutterFlowTheme.of(context).bGBlur,
            offset: Offset(
              0.0,
              2.0,
            ),
          )
        ],
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).bGCardPrimary1,
            FlutterFlowTheme.of(context).bGCardPrimary2
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(0.0, -1.0),
          end: AlignmentDirectional(0, 1.0),
        ),
        borderRadius: BorderRadius.circular(24.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokePrimary,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              height: 64.0,
              decoration: BoxDecoration(),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  wrapWithModel(
                    model: _model.popUpButtonIndicatorLightModel,
                    updateCallback: () => safeSetState(() {}),
                    child: PopUpButtonIndicatorLightWidget(
                      buttonBorder: FlutterFlowTheme.of(context).bGCardSubcard1,
                      popUpIcon: widget!.popUpIcon!,
                      buttonWidth: 64.0,
                      buttonHeight: 64.0,
                      smallCircleColor: valueOrDefault<Color>(
                        widget!.innerCircleColor,
                        FlutterFlowTheme.of(context).progressAvoid,
                      ),
                      smallCircleBorderColor: valueOrDefault<Color>(
                        widget!.innerlCircleBorderColor,
                        FlutterFlowTheme.of(context).progressAvoid,
                      ),
                      buttonGradientColor1:
                          FlutterFlowTheme.of(context).iconTertiary,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 0.0),
              child: Container(
                width: double.infinity,
                height: 94.0,
                decoration: BoxDecoration(),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 16.0),
                      child: Text(
                        widget!.warningLabel,
                        textAlign: TextAlign.center,
                        style: FlutterFlowTheme.of(context).bodyLarge.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: FlutterFlowTheme.of(context).textPrimary,
                              fontSize: 20.0,
                              letterSpacing: 0.0,
                            ),
                      ),
                    ),
                    if (valueOrDefault<bool>(
                      widget!.warningSubLabel != null &&
                          widget!.warningSubLabel != '',
                      false,
                    ))
                      Expanded(
                        child: Text(
                          widget!.warningSubLabel,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          style: FlutterFlowTheme.of(context)
                              .labelLarge
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color:
                                    FlutterFlowTheme.of(context).textSecondary,
                                fontSize: 14.0,
                                letterSpacing: 0.0,
                              ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Container(
              width: double.infinity,
              height: 44.0,
              decoration: BoxDecoration(),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  wrapWithModel(
                    model: _model.secondaryButtonModel,
                    updateCallback: () => safeSetState(() {}),
                    child: SecondaryButtonWidget(
                      buttonName: widget!.secondaryButtonName,
                      isDisabled: false,
                      buttonFontSize: 16.0,
                      buttonWidth: MediaQuery.sizeOf(context).width * 0.30,
                      onTap: () async {
                        await widget.button1Action?.call();
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  wrapWithModel(
                    model: _model.primaryButtonModel,
                    updateCallback: () => safeSetState(() {}),
                    child: PrimaryButtonWidget(
                      buttonWidth: MediaQuery.sizeOf(context).width * 0.30,
                      buttonHeight: 44.0,
                      buttonName: widget!.primaryButtonName,
                      isDisabled: false,
                      buttonFontSize: 16.0,
                      onTap: () async {
                        await widget.button2Action?.call();
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ].divide(SizedBox(width: 10.0)),
              ),
            ),
          ].divide(SizedBox(height: 15.0)),
        ),
      ),
    );
  }
}
