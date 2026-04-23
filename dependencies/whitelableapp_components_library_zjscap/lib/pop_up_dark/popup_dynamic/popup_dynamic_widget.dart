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
import 'popup_dynamic_model.dart';
export 'popup_dynamic_model.dart';

class PopupDynamicWidget extends StatefulWidget {
  const PopupDynamicWidget({
    super.key,
    String? labelText1,
    String? labelText2,
    required this.button1Action,
    required this.button2Action,
    this.secondaryButtonName,
    this.primaryButtonName,
    Color? iconColor,
    this.width,
    this.bgColor1,
    this.bgColor2,
    this.borderColor,
    this.popupRadius,
  })  : this.labelText1 = labelText1 ?? 'Label Text1',
        this.labelText2 = labelText2 ?? 'labelText2',
        this.iconColor = iconColor ?? const Color(0xFFED5165);

  final String labelText1;
  final String labelText2;
  final Future Function()? button1Action;
  final Future Function()? button2Action;
  final String? secondaryButtonName;
  final String? primaryButtonName;
  final Color iconColor;
  final double? width;
  final Color? bgColor1;
  final Color? bgColor2;
  final Color? borderColor;
  final double? popupRadius;

  @override
  State<PopupDynamicWidget> createState() => _PopupDynamicWidgetState();
}

class _PopupDynamicWidgetState extends State<PopupDynamicWidget> {
  late PopupDynamicModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PopupDynamicModel());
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
        gradient: LinearGradient(
          colors: [
            valueOrDefault<Color>(
              widget!.bgColor1,
              FlutterFlowTheme.of(context).bGCardPrimary1,
            ),
            valueOrDefault<Color>(
              widget!.bgColor2,
              FlutterFlowTheme.of(context).bGCardPrimary2,
            )
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.popupRadius,
          24.0,
        )),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.borderColor,
            FlutterFlowTheme.of(context).strokePrimary,
          ),
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: double.infinity,
              height: 64.0,
              decoration: BoxDecoration(),
              child: wrapWithModel(
                model: _model.popUpButtonIndicatorLightModel,
                updateCallback: () => safeSetState(() {}),
                child: PopUpButtonIndicatorLightWidget(
                  buttonBorder: FlutterFlowTheme.of(context).strokeWhite,
                  popUpIcon: Icon(
                    FFIcons.kplay,
                    color: FlutterFlowTheme.of(context).iconSecondary,
                    size: 16.0,
                  ),
                  buttonWidth: 64.0,
                  buttonHeight: 64.0,
                  smallCircleColor: valueOrDefault<Color>(
                    widget!.iconColor,
                    FlutterFlowTheme.of(context).iconTertiary,
                  ),
                  smallCircleBorderColor: valueOrDefault<Color>(
                    widget!.iconColor,
                    FlutterFlowTheme.of(context).progressAvoid,
                  ),
                  buttonGradientColor1:
                      FlutterFlowTheme.of(context).iconTertiary,
                ),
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
                    Text(
                      valueOrDefault<String>(
                        widget!.labelText1,
                        'Resume Subscription?',
                      ),
                      textAlign: TextAlign.center,
                      style: FlutterFlowTheme.of(context).bodyLarge.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: FlutterFlowTheme.of(context).textPrimary,
                            fontSize: 20.0,
                            letterSpacing: 0.0,
                          ),
                    ),
                    if (valueOrDefault<bool>(
                      widget!.labelText2 != null && widget!.labelText2 != '',
                      false,
                    ))
                      Flexible(
                        child: Text(
                          valueOrDefault<String>(
                            widget!.labelText2,
                            'Your subscription is ready to go. You’ll instantly get access to all features.',
                          ),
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
                  ].divide(SizedBox(height: 16.0)),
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
                  Flexible(
                    child: wrapWithModel(
                      model: _model.secondaryButtonModel,
                      updateCallback: () => safeSetState(() {}),
                      child: SecondaryButtonWidget(
                        buttonName: valueOrDefault<String>(
                          widget!.secondaryButtonName,
                          'Cancel',
                        ),
                        isDisabled: false,
                        buttonFontSize: 16.0,
                        buttonWidth: MediaQuery.sizeOf(context).width * 0.5,
                        hasIcon: false,
                        onTap: () async {
                          await widget.button1Action?.call();
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ),
                  Flexible(
                    child: wrapWithModel(
                      model: _model.primaryButtonModel,
                      updateCallback: () => safeSetState(() {}),
                      child: PrimaryButtonWidget(
                        buttonWidth: MediaQuery.sizeOf(context).width * 0.5,
                        buttonHeight: 44.0,
                        buttonName: valueOrDefault<String>(
                          widget!.primaryButtonName,
                          'Resume Now',
                        ),
                        isDisabled: false,
                        buttonFontSize: 16.0,
                        onTap: () async {
                          await widget.button2Action?.call();
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ),
                ].divide(SizedBox(width: 8.0)),
              ),
            ),
          ].divide(SizedBox(height: 15.0)),
        ),
      ),
    );
  }
}
