import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'text_field_with_label_default_model.dart';
export 'text_field_with_label_default_model.dart';

class TextFieldWithLabelDefaultWidget extends StatefulWidget {
  const TextFieldWithLabelDefaultWidget({
    super.key,
    this.hintText,
    this.hintTextSize,
    this.hintTextColor,
    this.initialValueTextColor,
    this.width,
    this.labelText,
    this.labelTextColor,
    this.borderColor,
    this.initialValue,
    this.height,
    double? labelTextSize,
    double? initialValueTextSize,
    double? borderRadius,
    this.bgColorLeft,
    this.bgColorRight,
  })  : this.labelTextSize = labelTextSize ?? 12.0,
        this.initialValueTextSize = initialValueTextSize ?? 16.0,
        this.borderRadius = borderRadius ?? 12.0;

  final String? hintText;
  final double? hintTextSize;
  final Color? hintTextColor;
  final Color? initialValueTextColor;
  final double? width;
  final String? labelText;
  final Color? labelTextColor;
  final Color? borderColor;
  final String? initialValue;
  final double? height;
  final double labelTextSize;
  final double initialValueTextSize;
  final double borderRadius;
  final Color? bgColorLeft;
  final Color? bgColorRight;

  @override
  State<TextFieldWithLabelDefaultWidget> createState() =>
      _TextFieldWithLabelDefaultWidgetState();
}

class _TextFieldWithLabelDefaultWidgetState
    extends State<TextFieldWithLabelDefaultWidget> {
  late TextFieldWithLabelDefaultModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TextFieldWithLabelDefaultModel());

    _model.textController ??= TextEditingController(text: widget!.initialValue);
    _model.textFieldFocusNode ??= FocusNode();
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget!.height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            valueOrDefault<Color>(
              widget!.bgColorLeft,
              FlutterFlowTheme.of(context).bGCardPrimary1,
            ),
            valueOrDefault<Color>(
              widget!.bgColorRight,
              FlutterFlowTheme.of(context).bGCardPrimary2,
            )
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.borderRadius,
          12.0,
        )),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.borderColor,
            FlutterFlowTheme.of(context).strokeSecondary,
          ),
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: MediaQuery.sizeOf(context).width * 1.0,
              child: TextFormField(
                controller: _model.textController,
                focusNode: _model.textFieldFocusNode,
                onChanged: (_) => EasyDebounce.debounce(
                  '_model.textController',
                  Duration(milliseconds: 0),
                  () => safeSetState(() {}),
                ),
                autofocus: false,
                textInputAction: TextInputAction.search,
                obscureText: false,
                decoration: InputDecoration(
                  isDense: true,
                  labelText: valueOrDefault<String>(
                    widget!.labelText,
                    'Meal Title',
                  ),
                  labelStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        color: valueOrDefault<Color>(
                          widget!.labelTextColor,
                          FlutterFlowTheme.of(context).textSecondary,
                        ),
                        fontSize: valueOrDefault<double>(
                          widget!.labelTextSize,
                          12.0,
                        ),
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.normal,
                      ),
                  alignLabelWithHint: false,
                  hintText: valueOrDefault<String>(
                    widget!.hintText,
                    'Enter your Meal Title',
                  ),
                  hintStyle: FlutterFlowTheme.of(context).labelMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        color: widget!.hintTextColor,
                        fontSize: valueOrDefault<double>(
                          widget!.hintTextSize,
                          16.0,
                        ),
                        letterSpacing: 0.0,
                      ),
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                ),
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: valueOrDefault<Color>(
                        widget!.initialValueTextColor,
                        FlutterFlowTheme.of(context).textPrimary,
                      ),
                      fontSize: valueOrDefault<double>(
                        widget!.initialValueTextSize,
                        16.0,
                      ),
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w500,
                    ),
                textAlign: TextAlign.start,
                cursorColor: FlutterFlowTheme.of(context).primaryText,
                validator: _model.textControllerValidator.asValidator(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
