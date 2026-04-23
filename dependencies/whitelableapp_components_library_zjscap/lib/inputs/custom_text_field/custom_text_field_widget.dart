import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'custom_text_field_model.dart';
export 'custom_text_field_model.dart';

class CustomTextFieldWidget extends StatefulWidget {
  const CustomTextFieldWidget({
    super.key,
    required this.textField,
    this.icon,
    Color? borderColor,
    Color? focusBorderColor,
    Color? errorBorderColor,
    bool? hasClear,
    int? maxLines,
    int? hintTextLineHeight,
    this.onChange,
    this.onSubmit,
    double? borderRadius,
    this.hoverColor,
    this.height,
    bool? autofocus,
  })  : this.borderColor = borderColor ?? Colors.white,
        this.focusBorderColor = focusBorderColor ?? const Color(0xFFDAE5ED),
        this.errorBorderColor = errorBorderColor ?? const Color(0xFFFF5963),
        this.hasClear = hasClear ?? true,
        this.maxLines = maxLines ?? 1,
        this.hintTextLineHeight = hintTextLineHeight ?? 1,
        this.borderRadius = borderRadius ?? 12.0,
        this.autofocus = autofocus ?? false;

  final String? textField;
  final Widget? icon;
  final Color borderColor;
  final Color focusBorderColor;
  final Color errorBorderColor;
  final bool hasClear;
  final int maxLines;
  final int hintTextLineHeight;
  final Future Function()? onChange;
  final Future Function()? onSubmit;
  final double borderRadius;
  final Color? hoverColor;
  final double? height;
  final bool autofocus;

  @override
  State<CustomTextFieldWidget> createState() => _CustomTextFieldWidgetState();
}

class _CustomTextFieldWidgetState extends State<CustomTextFieldWidget> {
  late CustomTextFieldModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CustomTextFieldModel());

    _model.textController ??= TextEditingController();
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
      width: double.infinity,
      height: widget!.height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).bGCardPrimary1,
            FlutterFlowTheme.of(context).bGCardPrimary2
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokePrimary,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            child: TextFormField(
              controller: _model.textController,
              focusNode: _model.textFieldFocusNode,
              onChanged: (_) => EasyDebounce.debounce(
                '_model.textController',
                Duration(milliseconds: 300),
                () async {
                  await widget.onChange?.call();
                },
              ),
              autofocus: widget!.autofocus,
              obscureText: false,
              decoration: InputDecoration(
                isDense: true,
                alignLabelWithHint: true,
                hintText: widget!.textField,
                hintStyle: FlutterFlowTheme.of(context).labelLarge.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      letterSpacing: 0.0,
                      lineHeight: valueOrDefault<double>(
                        widget!.hintTextLineHeight.toDouble(),
                        1.0,
                      ),
                    ),
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                focusedErrorBorder: InputBorder.none,
                hoverColor: valueOrDefault<Color>(
                  widget!.hoverColor,
                  FlutterFlowTheme.of(context).secondaryBackground,
                ),
                prefixIcon: widget!.icon,
                suffixIcon: _model.textController!.text.isNotEmpty
                    ? InkWell(
                        onTap: () async {
                          _model.textController?.clear();
                          await widget.onChange?.call();
                          safeSetState(() {});
                        },
                        child: Icon(
                          Icons.clear,
                          color: FlutterFlowTheme.of(context).iconSecondary,
                          size: 16.0,
                        ),
                      )
                    : null,
              ),
              style: FlutterFlowTheme.of(context).labelLarge.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    color: FlutterFlowTheme.of(context).textSecondary,
                    letterSpacing: 0.0,
                  ),
              textAlign: TextAlign.start,
              maxLines: valueOrDefault<int>(
                widget!.maxLines,
                1,
              ),
              cursorColor: FlutterFlowTheme.of(context).primaryText,
              validator: _model.textControllerValidator.asValidator(context),
            ),
          ),
        ],
      ),
    );
  }
}
