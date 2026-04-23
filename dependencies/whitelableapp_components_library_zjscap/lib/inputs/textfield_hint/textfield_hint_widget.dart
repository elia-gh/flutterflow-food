import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'textfield_hint_model.dart';
export 'textfield_hint_model.dart';

class TextfieldHintWidget extends StatefulWidget {
  const TextfieldHintWidget({
    super.key,
    this.width,
    this.fillColor,
    this.borderColor,
    this.hintFontSize,
    this.hintTextColor,
    this.textSize,
    this.textColor,
    this.hintText,
    this.labelText,
  });

  final double? width;
  final Color? fillColor;
  final Color? borderColor;
  final double? hintFontSize;
  final Color? hintTextColor;
  final double? textSize;
  final Color? textColor;
  final String? hintText;
  final String? labelText;

  @override
  State<TextfieldHintWidget> createState() => _TextfieldHintWidgetState();
}

class _TextfieldHintWidgetState extends State<TextfieldHintWidget> {
  late TextfieldHintModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TextfieldHintModel());

    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: _model.textController,
      focusNode: _model.textFieldFocusNode,
      onChanged: (_) => EasyDebounce.debounce(
        '_model.textController',
        Duration(milliseconds: 0),
        () => safeSetState(() {}),
      ),
      autofocus: false,
      obscureText: false,
      decoration: InputDecoration(
        isDense: false,
        labelText: widget!.labelText,
        labelStyle: FlutterFlowTheme.of(context).bodyMedium.override(
              fontFamily: 'SF Pro Display',
              package: 'whitelableapp_components_library_zjscap',
              color: valueOrDefault<Color>(
                widget!.textColor,
                FlutterFlowTheme.of(context).textPrimary,
              ),
              fontSize: valueOrDefault<double>(
                widget!.textSize,
                16.0,
              ),
              letterSpacing: 0.0,
              fontWeight: FontWeight.normal,
            ),
        alignLabelWithHint: true,
        hintText: widget!.hintText,
        hintStyle: FlutterFlowTheme.of(context).labelMedium.override(
              fontFamily: 'SF Pro Display',
              package: 'whitelableapp_components_library_zjscap',
              color: valueOrDefault<Color>(
                widget!.hintTextColor,
                FlutterFlowTheme.of(context).textSecondary,
              ),
              fontSize: valueOrDefault<double>(
                widget!.hintFontSize,
                16.0,
              ),
              letterSpacing: 0.0,
            ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: valueOrDefault<Color>(
              widget!.borderColor,
              FlutterFlowTheme.of(context).strokeSecondary,
            ),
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
        fillColor: valueOrDefault<Color>(
          widget!.fillColor,
          FlutterFlowTheme.of(context).secondaryBackground,
        ),
        contentPadding: EdgeInsets.all(12.0),
      ),
      style: FlutterFlowTheme.of(context).bodyMedium.override(
            fontFamily: 'SF Pro Display',
            package: 'whitelableapp_components_library_zjscap',
            color: valueOrDefault<Color>(
              widget!.textColor,
              FlutterFlowTheme.of(context).textPrimary,
            ),
            fontSize: valueOrDefault<double>(
              widget!.textSize,
              16.0,
            ),
            letterSpacing: 0.0,
            fontWeight: FontWeight.normal,
          ),
      cursorColor: FlutterFlowTheme.of(context).primaryText,
      enableInteractiveSelection: true,
      validator: _model.textControllerValidator.asValidator(context),
    );
  }
}
