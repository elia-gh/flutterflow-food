import '/buttons/button/primary_button/primary_button_widget.dart';
import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pop_up_dark/pop_up_button_indicator_dark/pop_up_button_indicator_dark_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'popup_dark_confirmation_dialog_model.dart';
export 'popup_dark_confirmation_dialog_model.dart';

class PopupDarkConfirmationDialogWidget extends StatefulWidget {
  const PopupDarkConfirmationDialogWidget({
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
  State<PopupDarkConfirmationDialogWidget> createState() =>
      _PopupDarkConfirmationDialogWidgetState();
}

class _PopupDarkConfirmationDialogWidgetState
    extends State<PopupDarkConfirmationDialogWidget> {
  late PopupDarkConfirmationDialogModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PopupDarkConfirmationDialogModel());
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
        color: Color(0x80000000),
        boxShadow: [
          BoxShadow(
            blurRadius: 36.0,
            color: Color(0x33000000),
            offset: Offset(0.0, 0.0),
          )
        ],
        borderRadius: BorderRadius.circular(24.0),
        border: Border.all(
          color: Color(0x33FFFFFF),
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
              child: wrapWithModel(
                model: _model.popUpButtonIndicatorDarkModel,
                updateCallback: () => safeSetState(() {}),
                child: PopUpButtonIndicatorDarkWidget(
                  container1Border: Color(0x33FFFFFF),
                  popUpIcon: FaIcon(
                    FontAwesomeIcons.exclamation,
                    color: FlutterFlowTheme.of(context).iconColorDarkGray,
                    size: 16.0,
                  ),
                  warningCircleColor:
                      FlutterFlowTheme.of(context).progressAvoid,
                  warningCircleBorderColor:
                      FlutterFlowTheme.of(context).progressAvoid,
                  container1FillColor:
                      FlutterFlowTheme.of(context).iconColorDarkGray,
                  container2Border: Color(0x4D2A2C32),
                ),
              ),
            ),
            Container(
              width: MediaQuery.sizeOf(context).width * 1.0,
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
                            color: FlutterFlowTheme.of(context).info,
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
                            color: FlutterFlowTheme.of(context).textColorGray,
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
