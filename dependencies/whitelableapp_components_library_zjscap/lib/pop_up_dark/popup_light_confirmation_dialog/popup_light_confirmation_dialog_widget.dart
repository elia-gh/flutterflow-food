import '/buttons/button/primary_button/primary_button_widget.dart';
import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pop_up_dark/pop_up_button_indicator_light/pop_up_button_indicator_light_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'popup_light_confirmation_dialog_model.dart';
export 'popup_light_confirmation_dialog_model.dart';

class PopupLightConfirmationDialogWidget extends StatefulWidget {
  const PopupLightConfirmationDialogWidget({
    super.key,
    String? labelText1,
    String? labelText2,
    required this.button1Action,
    required this.button2Action,
  })  : this.labelText1 = labelText1 ?? 'Label Text1',
        this.labelText2 = labelText2 ?? 'labelText2';

  final String labelText1;
  final String labelText2;
  final Future Function()? button1Action;
  final Future Function()? button2Action;

  @override
  State<PopupLightConfirmationDialogWidget> createState() =>
      _PopupLightConfirmationDialogWidgetState();
}

class _PopupLightConfirmationDialogWidgetState
    extends State<PopupLightConfirmationDialogWidget> {
  late PopupLightConfirmationDialogModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PopupLightConfirmationDialogModel());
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
            blurRadius: 16.0,
            color: Color(0x66EAEFFF),
            offset: Offset(
              -10.0,
              -10.0,
            ),
          )
        ],
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).cardBg,
            FlutterFlowTheme.of(context).cardBg
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(0.0, 1.0),
          end: AlignmentDirectional(0, -1.0),
        ),
        borderRadius: BorderRadius.circular(24.0),
        border: Border.all(
          color: Color(0x4DFFFFFF),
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
                      buttonBorder: FlutterFlowTheme.of(context).gray400,
                      popUpIcon: FaIcon(
                        FontAwesomeIcons.exclamation,
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        size: 16.0,
                      ),
                      buttonWidth: 64.0,
                      buttonHeight: 64.0,
                      smallCircleColor:
                          FlutterFlowTheme.of(context).progressAvoid,
                      smallCircleBorderColor:
                          FlutterFlowTheme.of(context).progressAvoid,
                      buttonGradientColor1: FlutterFlowTheme.of(context).cardBg,
                    ),
                  ),
                ],
              ),
            ),
            Container(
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
                      widget!.labelText1,
                      style: FlutterFlowTheme.of(context).bodyLarge.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: FlutterFlowTheme.of(context).textPrimary,
                            fontSize: 20.0,
                            letterSpacing: 0.0,
                          ),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 16.0),
                    child: Text(
                      widget!.labelText2,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      style: FlutterFlowTheme.of(context).labelLarge.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: FlutterFlowTheme.of(context).textSecondary,
                            fontSize: 14.0,
                            letterSpacing: 0.0,
                          ),
                    ),
                  ),
                ],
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
                      buttonName: 'Quit Now',
                      isDisabled: false,
                      buttonFontSize: 16.0,
                      onTap: () async {
                        await widget.button1Action?.call();
                      },
                    ),
                  ),
                  wrapWithModel(
                    model: _model.primaryButtonModel,
                    updateCallback: () => safeSetState(() {}),
                    child: PrimaryButtonWidget(
                      buttonWidth: 140.0,
                      buttonHeight: 44.0,
                      buttonName: 'Resume',
                      isDisabled: false,
                      buttonFontSize: 16.0,
                      onTap: () async {
                        await widget.button2Action?.call();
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
