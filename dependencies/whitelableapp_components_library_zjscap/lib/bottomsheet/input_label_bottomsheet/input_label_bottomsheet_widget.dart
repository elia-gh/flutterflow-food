import '/buttons/button/primary_button/primary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'input_label_bottomsheet_model.dart';
export 'input_label_bottomsheet_model.dart';

class InputLabelBottomsheetWidget extends StatefulWidget {
  const InputLabelBottomsheetWidget({
    super.key,
    bool? showDragIcon,
    this.containerRadius,
    this.containerInnerPadding,
    this.labelFontSize,
    this.containerLabel,
    this.buttonWidth,
    this.buttonLabel,
    this.buttonHeight,
    this.onTapSaveAction,
    this.textFieldLabel,
    this.textFieldRadius,
    this.textFieldBorderColor,
    this.textFieldLabelFontSize,
    this.textFieldInitialValue,
    this.textFieldHint,
  }) : this.showDragIcon = showDragIcon ?? false;

  final bool showDragIcon;
  final double? containerRadius;
  final double? containerInnerPadding;
  final double? labelFontSize;
  final String? containerLabel;
  final double? buttonWidth;
  final String? buttonLabel;
  final double? buttonHeight;
  final Future Function()? onTapSaveAction;
  final String? textFieldLabel;
  final double? textFieldRadius;
  final Color? textFieldBorderColor;
  final double? textFieldLabelFontSize;
  final String? textFieldInitialValue;
  final String? textFieldHint;

  @override
  State<InputLabelBottomsheetWidget> createState() =>
      _InputLabelBottomsheetWidgetState();
}

class _InputLabelBottomsheetWidgetState
    extends State<InputLabelBottomsheetWidget> {
  late InputLabelBottomsheetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => InputLabelBottomsheetModel());

    _model.textController ??=
        TextEditingController(text: widget!.textFieldInitialValue);
    _model.textFieldFocusNode ??= FocusNode();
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
        if (widget!.showDragIcon)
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
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                    borderRadius: BorderRadius.circular(valueOrDefault<double>(
                      widget!.textFieldRadius,
                      12.0,
                    )),
                    border: Border.all(
                      color: valueOrDefault<Color>(
                        widget!.textFieldBorderColor,
                        FlutterFlowTheme.of(context).gray300,
                      ),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(12.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 4.0),
                          child: Text(
                            valueOrDefault<String>(
                              widget!.textFieldLabel,
                              'Workout Plan Name',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: FlutterFlowTheme.of(context)
                                      .textSecondary,
                                  letterSpacing: 0.0,
                                ),
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          child: TextFormField(
                            controller: _model.textController,
                            focusNode: _model.textFieldFocusNode,
                            autofocus: false,
                            obscureText: false,
                            decoration: InputDecoration(
                              isDense: true,
                              labelStyle: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    letterSpacing: 0.0,
                                  ),
                              hintText: valueOrDefault<String>(
                                widget!.textFieldHint,
                                'One of My Favorite',
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0x00000000),
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0x00000000),
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: FlutterFlowTheme.of(context).error,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: FlutterFlowTheme.of(context).error,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              filled: true,
                              fillColor: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  fontSize: 16.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                ),
                            maxLines: null,
                            cursorColor:
                                FlutterFlowTheme.of(context).primaryText,
                            validator: _model.textControllerValidator
                                .asValidator(context),
                          ),
                        ),
                      ],
                    ),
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
