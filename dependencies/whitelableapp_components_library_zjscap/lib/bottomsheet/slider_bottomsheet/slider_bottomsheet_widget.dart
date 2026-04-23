import '/buttons/button/primary_button/primary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'slider_bottomsheet_model.dart';
export 'slider_bottomsheet_model.dart';

class SliderBottomsheetWidget extends StatefulWidget {
  const SliderBottomsheetWidget({
    super.key,
    this.containerRadius,
    this.containerInnerPadding,
    this.labelFontSize,
    this.containerLabel,
    this.buttonWidth,
    this.buttonLabel,
    this.buttonHeight,
    this.onTapSaveAction,
  });

  final double? containerRadius;
  final double? containerInnerPadding;
  final double? labelFontSize;
  final String? containerLabel;
  final double? buttonWidth;
  final String? buttonLabel;
  final double? buttonHeight;
  final Future Function()? onTapSaveAction;

  @override
  State<SliderBottomsheetWidget> createState() =>
      _SliderBottomsheetWidgetState();
}

class _SliderBottomsheetWidgetState extends State<SliderBottomsheetWidget> {
  late SliderBottomsheetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SliderBottomsheetModel());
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
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  borderRadius: BorderRadius.circular(50.0),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(valueOrDefault<double>(
                widget!.containerRadius,
                16.0,
              )),
              topRight: Radius.circular(valueOrDefault<double>(
                widget!.containerRadius,
                16.0,
              )),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(valueOrDefault<double>(
              widget!.containerInnerPadding,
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
                            widget!.containerLabel,
                            '--',
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    fontSize: valueOrDefault<double>(
                                      widget!.labelFontSize,
                                      20.0,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                  ),
                        ),
                      ),
                      wrapWithModel(
                        model: _model.primaryButtonModel,
                        updateCallback: () => safeSetState(() {}),
                        child: PrimaryButtonWidget(
                          buttonWidth: valueOrDefault<double>(
                            widget!.buttonWidth,
                            62.0,
                          ),
                          buttonHeight: widget!.buttonHeight,
                          buttonName: valueOrDefault<String>(
                            widget!.buttonLabel,
                            'Save',
                          ),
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
              ].addToEnd(SizedBox(height: 24.0)),
            ),
          ),
        ),
      ],
    );
  }
}
