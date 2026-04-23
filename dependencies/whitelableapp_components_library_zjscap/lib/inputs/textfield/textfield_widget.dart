import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'textfield_model.dart';
export 'textfield_model.dart';

class TextfieldWidget extends StatefulWidget {
  const TextfieldWidget({
    super.key,
    this.hintText,
    this.hintTextSize,
    this.hintTextColor,
    this.initialValueTextColor,
    this.initialValueText,
    this.initialValueTextSize,
    this.bgColor,
    this.height,
    this.width,
    this.borderColor,
    this.focusBorderColor,
    this.errorBorderColor,
    double? borderRadiusTopRight,
    double? borderRadiusBottomLeft,
    double? borderRadiusBottomRight,
    double? borderRadiusTopLeft,
    this.onChange,
  })  : this.borderRadiusTopRight = borderRadiusTopRight ?? 12.0,
        this.borderRadiusBottomLeft = borderRadiusBottomLeft ?? 12.0,
        this.borderRadiusBottomRight = borderRadiusBottomRight ?? 12.0,
        this.borderRadiusTopLeft = borderRadiusTopLeft ?? 12.0;

  final String? hintText;
  final double? hintTextSize;
  final Color? hintTextColor;
  final Color? initialValueTextColor;
  final String? initialValueText;
  final double? initialValueTextSize;
  final Color? bgColor;
  final double? height;
  final double? width;
  final Color? borderColor;
  final Color? focusBorderColor;
  final Color? errorBorderColor;
  final double borderRadiusTopRight;
  final double borderRadiusBottomLeft;
  final double borderRadiusBottomRight;
  final double borderRadiusTopLeft;
  final Future Function()? onChange;

  @override
  State<TextfieldWidget> createState() => _TextfieldWidgetState();
}

class _TextfieldWidgetState extends State<TextfieldWidget> {
  late TextfieldModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TextfieldModel());

    _model.textController ??=
        TextEditingController(text: widget!.initialValueText);
    _model.textFieldFocusNode ??= FocusNode();
    _model.textFieldFocusNode!.addListener(() => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget!.width,
      child: TextFormField(
        controller: _model.textController,
        focusNode: _model.textFieldFocusNode,
        onChanged: (_) => EasyDebounce.debounce(
          '_model.textController',
          Duration(milliseconds: 0),
          () async {
            await widget.onChange?.call();
          },
        ),
        autofocus: false,
        obscureText: false,
        decoration: InputDecoration(
          isDense: false,
          hintText: widget!.hintText,
          hintStyle: FlutterFlowTheme.of(context).labelLarge.override(
                fontFamily: 'SF Pro Display',
                package: 'whitelableapp_components_library_zjscap',
                color: valueOrDefault<Color>(
                  widget!.hintTextColor,
                  FlutterFlowTheme.of(context).iconTertiaryColor,
                ),
                fontSize: widget!.hintTextSize,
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
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(valueOrDefault<double>(
                widget!.borderRadiusTopLeft,
                12.0,
              )),
              topRight: Radius.circular(valueOrDefault<double>(
                widget!.borderRadiusTopRight,
                12.0,
              )),
              bottomLeft: Radius.circular(valueOrDefault<double>(
                widget!.borderRadiusBottomLeft,
                12.0,
              )),
              bottomRight: Radius.circular(valueOrDefault<double>(
                widget!.borderRadiusBottomRight,
                12.0,
              )),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: valueOrDefault<Color>(
                widget!.focusBorderColor,
                FlutterFlowTheme.of(context).secondaryBackground,
              ),
              width: 1.0,
            ),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(valueOrDefault<double>(
                widget!.borderRadiusTopLeft,
                12.0,
              )),
              topRight: Radius.circular(valueOrDefault<double>(
                widget!.borderRadiusTopRight,
                12.0,
              )),
              bottomLeft: Radius.circular(valueOrDefault<double>(
                widget!.borderRadiusBottomLeft,
                12.0,
              )),
              bottomRight: Radius.circular(valueOrDefault<double>(
                widget!.borderRadiusBottomRight,
                12.0,
              )),
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: valueOrDefault<Color>(
                widget!.errorBorderColor,
                FlutterFlowTheme.of(context).error,
              ),
              width: 1.0,
            ),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(valueOrDefault<double>(
                widget!.borderRadiusTopLeft,
                12.0,
              )),
              topRight: Radius.circular(valueOrDefault<double>(
                widget!.borderRadiusTopRight,
                12.0,
              )),
              bottomLeft: Radius.circular(valueOrDefault<double>(
                widget!.borderRadiusBottomLeft,
                12.0,
              )),
              bottomRight: Radius.circular(valueOrDefault<double>(
                widget!.borderRadiusBottomRight,
                12.0,
              )),
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: valueOrDefault<Color>(
                widget!.errorBorderColor,
                FlutterFlowTheme.of(context).error,
              ),
              width: 1.0,
            ),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(valueOrDefault<double>(
                widget!.borderRadiusTopLeft,
                12.0,
              )),
              topRight: Radius.circular(valueOrDefault<double>(
                widget!.borderRadiusTopRight,
                12.0,
              )),
              bottomLeft: Radius.circular(valueOrDefault<double>(
                widget!.borderRadiusBottomLeft,
                12.0,
              )),
              bottomRight: Radius.circular(valueOrDefault<double>(
                widget!.borderRadiusBottomRight,
                12.0,
              )),
            ),
          ),
          filled: true,
          fillColor: valueOrDefault<Color>(
            widget!.bgColor,
            FlutterFlowTheme.of(context).secondaryBackground,
          ),
          contentPadding: EdgeInsets.all(12.0),
          hoverColor: Colors.transparent,
        ),
        style: FlutterFlowTheme.of(context).labelLarge.override(
              fontFamily: 'SF Pro Display',
              package: 'whitelableapp_components_library_zjscap',
              color: widget!.initialValueTextColor,
              fontSize: widget!.initialValueTextSize,
              letterSpacing: 0.0,
            ),
        textAlign: TextAlign.start,
        cursorColor: FlutterFlowTheme.of(context).primaryText,
        validator: _model.textControllerValidator.asValidator(context),
      ),
    );
  }
}
