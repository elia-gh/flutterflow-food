import '/buttons/button/primary_button/primary_button_widget.dart';
import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/buttons/button/tertiary_button/tertiary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'popup_header_model.dart';
export 'popup_header_model.dart';

class PopupHeaderWidget extends StatefulWidget {
  const PopupHeaderWidget({
    super.key,
    this.headerText,
    this.subText,
    this.headerFontSize,
    this.headerFontColor,
    this.subtextFontSize,
    this.subtextFontColor,
    bool? showPrimaryButton,
    bool? showSecondaryButton,
    bool? showTertiaryButton,
    this.buttonsWidth,
    this.buttonsHeight,
    this.buttonsFontSize,
    this.primaryButtonName,
    this.secondaryButtonName,
    this.tertiaryButtonName,
    this.primaryButtonAction,
    this.secondaryButtonAction,
    this.tertiaryButtonAction,
    bool? showHeaderText,
    bool? showSubtext,
    bool? isPrimaryBtnDisabled,
  })  : this.showPrimaryButton = showPrimaryButton ?? false,
        this.showSecondaryButton = showSecondaryButton ?? false,
        this.showTertiaryButton = showTertiaryButton ?? false,
        this.showHeaderText = showHeaderText ?? false,
        this.showSubtext = showSubtext ?? false,
        this.isPrimaryBtnDisabled = isPrimaryBtnDisabled ?? false;

  final String? headerText;
  final String? subText;
  final double? headerFontSize;
  final Color? headerFontColor;
  final double? subtextFontSize;
  final Color? subtextFontColor;
  final bool showPrimaryButton;
  final bool showSecondaryButton;
  final bool showTertiaryButton;
  final double? buttonsWidth;
  final double? buttonsHeight;
  final int? buttonsFontSize;
  final String? primaryButtonName;
  final String? secondaryButtonName;
  final String? tertiaryButtonName;
  final Future Function()? primaryButtonAction;
  final Future Function()? secondaryButtonAction;
  final Future Function()? tertiaryButtonAction;
  final bool showHeaderText;
  final bool showSubtext;
  final bool isPrimaryBtnDisabled;

  @override
  State<PopupHeaderWidget> createState() => _PopupHeaderWidgetState();
}

class _PopupHeaderWidgetState extends State<PopupHeaderWidget> {
  late PopupHeaderModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PopupHeaderModel());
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
      children: [
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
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
                            color: widget!.headerFontColor,
                            fontSize: widget!.headerFontSize,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (widget!.showTertiaryButton)
                        wrapWithModel(
                          model: _model.tertiaryButtonModel,
                          updateCallback: () => safeSetState(() {}),
                          updateOnChange: true,
                          child: TertiaryButtonWidget(
                            buttonWidth: widget!.buttonsWidth,
                            buttonHeight: widget!.buttonsHeight,
                            buttonName: widget!.tertiaryButtonName,
                            isDisabled: false,
                            buttonFontSize: widget!.buttonsFontSize,
                            onTap: () async {
                              await widget.tertiaryButtonAction?.call();
                            },
                          ),
                        ),
                      if (widget!.showSecondaryButton)
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              4.0, 0.0, 0.0, 0.0),
                          child: wrapWithModel(
                            model: _model.secondaryButtonModel,
                            updateCallback: () => safeSetState(() {}),
                            updateOnChange: true,
                            child: SecondaryButtonWidget(
                              buttonName: widget!.secondaryButtonName,
                              isDisabled: false,
                              buttonFontSize:
                                  widget!.buttonsFontSize?.toDouble(),
                              buttonWidth: widget!.buttonsWidth,
                              buttonHeight: widget!.buttonsHeight,
                              hasIcon: false,
                              onTap: () async {
                                await widget.secondaryButtonAction?.call();
                              },
                            ),
                          ),
                        ),
                      if (widget!.showPrimaryButton)
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              4.0, 0.0, 0.0, 0.0),
                          child: wrapWithModel(
                            model: _model.primaryButtonModel,
                            updateCallback: () => safeSetState(() {}),
                            updateOnChange: true,
                            child: PrimaryButtonWidget(
                              buttonWidth: widget!.buttonsWidth,
                              buttonHeight: widget!.buttonsHeight,
                              buttonName: widget!.primaryButtonName,
                              isDisabled: widget!.isPrimaryBtnDisabled,
                              buttonFontSize:
                                  widget!.buttonsFontSize?.toDouble(),
                              onTap: () async {
                                await widget.primaryButtonAction?.call();
                              },
                            ),
                          ),
                        ),
                    ],
                  ),
                ].divide(SizedBox(width: 4.0)),
              ),
              if (widget!.showSubtext)
                Text(
                  valueOrDefault<String>(
                    widget!.subText,
                    'subtext',
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        color: widget!.subtextFontColor,
                        fontSize: widget!.subtextFontSize,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.normal,
                      ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
