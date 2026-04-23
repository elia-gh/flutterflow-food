import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'food_bottomsheet_model.dart';
export 'food_bottomsheet_model.dart';

class FoodBottomsheetWidget extends StatefulWidget {
  const FoodBottomsheetWidget({
    super.key,
    String? labelText1,
    Color? labelText1FontColor,
    this.buttonIconLeft,
    this.buttonIconRight,
    double? labeltext1FonSize,
    this.labelText2,
    double? labelText2FontSize,
    this.labelText2FontColor,
    this.onShare,
    this.onClose,
    this.labeltext3,
    this.labelText3FontColor,
    double? labelText3FontSize,
  })  : this.labelText1 = labelText1 ?? 'Label Text1',
        this.labelText1FontColor =
            labelText1FontColor ?? const Color(0xFF363C51),
        this.labeltext1FonSize = labeltext1FonSize ?? 20.0,
        this.labelText2FontSize = labelText2FontSize ?? 12.0,
        this.labelText3FontSize = labelText3FontSize ?? 12.0;

  final String labelText1;
  final Color labelText1FontColor;
  final Widget? buttonIconLeft;
  final Widget? buttonIconRight;
  final double labeltext1FonSize;
  final String? labelText2;
  final double labelText2FontSize;
  final Color? labelText2FontColor;
  final Future Function()? onShare;
  final Future Function()? onClose;
  final String? labeltext3;
  final Color? labelText3FontColor;
  final double labelText3FontSize;

  @override
  State<FoodBottomsheetWidget> createState() => _FoodBottomsheetWidgetState();
}

class _FoodBottomsheetWidgetState extends State<FoodBottomsheetWidget> {
  late FoodBottomsheetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodBottomsheetModel());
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
      children: [
        Row(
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
        Container(
          width: MediaQuery.sizeOf(context).width * 1.0,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                blurRadius: 0.0,
                color: FlutterFlowTheme.of(context).dropShadowXs,
                offset: Offset(
                  0.0,
                  1.0,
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
              begin: AlignmentDirectional(0.03, -1.0),
              end: AlignmentDirectional(-0.03, 1.0),
            ),
            borderRadius: BorderRadius.circular(16.0),
            border: Border.all(
              color: FlutterFlowTheme.of(context).strokeSecondary,
              width: 2.0,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(12.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  valueOrDefault<String>(
                    widget!.labelText1,
                    'Done!',
                  ),
                  style: FlutterFlowTheme.of(context).bodyLarge.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        color: valueOrDefault<Color>(
                          widget!.labelText1FontColor,
                          FlutterFlowTheme.of(context).textPrimary,
                        ),
                        fontSize: valueOrDefault<double>(
                          widget!.labeltext1FonSize,
                          20.0,
                        ),
                        letterSpacing: 0.0,
                      ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Text(
                      valueOrDefault<String>(
                        widget!.labelText2,
                        'Your recipe has been successfully saved!',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: valueOrDefault<Color>(
                              widget!.labelText2FontColor,
                              FlutterFlowTheme.of(context).textSecondary,
                            ),
                            fontSize: widget!.labelText2FontSize,
                            letterSpacing: 0.0,
                          ),
                    ),
                    Text(
                      valueOrDefault<String>(
                        widget!.labeltext3,
                        'Would you like to share it with others?',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: valueOrDefault<Color>(
                              widget!.labelText3FontColor,
                              FlutterFlowTheme.of(context).secondaryText,
                            ),
                            fontSize: valueOrDefault<double>(
                              widget!.labelText3FontSize,
                              12.0,
                            ),
                            letterSpacing: 0.0,
                          ),
                    ),
                  ],
                ),
                Container(
                  width: double.infinity,
                  height: 44.0,
                  decoration: BoxDecoration(),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          await widget.onShare?.call();
                        },
                        child: wrapWithModel(
                          model: _model.iconButtonModel1,
                          updateCallback: () => safeSetState(() {}),
                          child: IconButtonWidget(
                            buttonDiameter: 44.0,
                            borderColor: FlutterFlowTheme.of(context)
                                .strokeButtonSecondary,
                            innerPadding: 4.0,
                            buttonColor: FlutterFlowTheme.of(context)
                                .buttonSecondaryDefault,
                            isGradient: false,
                            buttonIcon: Icon(
                              FFIcons.kshare,
                              color: FlutterFlowTheme.of(context).iconPrimary,
                              size: 12.0,
                            ),
                            isDisabled: false,
                            buttonGradientColorLeft:
                                FlutterFlowTheme.of(context)
                                    .buttonSecondaryDefault,
                            buttonGradientColorRight:
                                FlutterFlowTheme.of(context)
                                    .buttonSecondaryDefault,
                            borderWidth: 1.0,
                            onTapAction: () async {},
                          ),
                        ),
                      ),
                      wrapWithModel(
                        model: _model.iconButtonModel2,
                        updateCallback: () => safeSetState(() {}),
                        child: IconButtonWidget(
                          buttonDiameter: 44.0,
                          borderColor: FlutterFlowTheme.of(context)
                              .strokeButtonSecondary,
                          innerPadding: 4.0,
                          buttonColor: FlutterFlowTheme.of(context)
                              .buttonSecondaryDefault,
                          isGradient: false,
                          buttonIcon: Icon(
                            Icons.close,
                            color: FlutterFlowTheme.of(context).iconPrimary,
                            size: 14.0,
                          ),
                          isDisabled: false,
                          buttonGradientColorLeft: FlutterFlowTheme.of(context)
                              .buttonSecondaryDefault,
                          buttonGradientColorRight: FlutterFlowTheme.of(context)
                              .buttonSecondaryDefault,
                          borderWidth: 1.0,
                          onTapAction: () async {
                            await widget.onClose?.call();
                          },
                        ),
                      ),
                    ].divide(SizedBox(width: 8.0)),
                  ),
                ),
              ].divide(SizedBox(height: 12.0)),
            ),
          ),
        ),
      ].divide(SizedBox(height: 8.0)),
    );
  }
}
