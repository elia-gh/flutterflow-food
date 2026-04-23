import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'textfield_gradient_model.dart';
export 'textfield_gradient_model.dart';

class TextfieldGradientWidget extends StatefulWidget {
  const TextfieldGradientWidget({
    super.key,
    this.hintText,
    this.hintTextSize,
    this.hintTextColor,
    this.initialValueTextColor,
    this.initialValueText,
    this.initialValueTextSize,
    this.height,
    this.width,
    this.borderColor,
    this.focusBorderColor,
    this.errorBorderColor,
    double? borderRadius,
    this.onChange,
    this.bgColor1,
    this.bgColor2,
    this.iconLeft,
    bool? hasIconLeft,
  })  : this.borderRadius = borderRadius ?? 12.0,
        this.hasIconLeft = hasIconLeft ?? false;

  final String? hintText;
  final double? hintTextSize;
  final Color? hintTextColor;
  final Color? initialValueTextColor;
  final String? initialValueText;
  final double? initialValueTextSize;
  final double? height;
  final double? width;
  final Color? borderColor;
  final Color? focusBorderColor;
  final Color? errorBorderColor;
  final double borderRadius;
  final Future Function()? onChange;
  final Color? bgColor1;
  final Color? bgColor2;
  final Widget? iconLeft;
  final bool hasIconLeft;

  @override
  State<TextfieldGradientWidget> createState() =>
      _TextfieldGradientWidgetState();
}

class _TextfieldGradientWidgetState extends State<TextfieldGradientWidget> {
  late TextfieldGradientModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TextfieldGradientModel());

    _model.textField1TextController ??=
        TextEditingController(text: widget!.initialValueText);
    _model.textField1FocusNode ??= FocusNode();
    _model.textField1FocusNode!.addListener(() => safeSetState(() {}));
    _model.textField2TextController ??=
        TextEditingController(text: widget!.initialValueText);
    _model.textField2FocusNode ??= FocusNode();
    _model.textField2FocusNode!.addListener(() => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: valueOrDefault<double>(
        widget!.height,
        60.0,
      ),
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
          begin: AlignmentDirectional(-1.0, 0.87),
          end: AlignmentDirectional(1.0, -0.87),
        ),
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.borderRadius,
          12.0,
        )),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.borderColor,
            FlutterFlowTheme.of(context).strokeTertiary,
          ),
          width: 1.0,
        ),
      ),
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Builder(
        builder: (context) {
          if (!widget!.hasIconLeft) {
            return Container(
              width: widget!.width,
              child: TextFormField(
                controller: _model.textField1TextController,
                focusNode: _model.textField1FocusNode,
                onChanged: (_) => EasyDebounce.debounce(
                  '_model.textField1TextController',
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
                        color: widget!.initialValueTextColor,
                        fontSize: valueOrDefault<double>(
                          widget!.initialValueTextSize,
                          16.0,
                        ),
                        letterSpacing: 0.0,
                      ),
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                  contentPadding: EdgeInsets.all(12.0),
                ),
                style: FlutterFlowTheme.of(context).labelLarge.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: widget!.initialValueTextColor,
                      fontSize: valueOrDefault<double>(
                        widget!.initialValueTextSize,
                        16.0,
                      ),
                      letterSpacing: 0.0,
                    ),
                textAlign: TextAlign.start,
                cursorColor: FlutterFlowTheme.of(context).primaryText,
                validator: _model.textField1TextControllerValidator
                    .asValidator(context),
              ),
            );
          } else {
            return Container(
              width: widget!.width,
              child: TextFormField(
                controller: _model.textField2TextController,
                focusNode: _model.textField2FocusNode,
                onChanged: (_) => EasyDebounce.debounce(
                  '_model.textField2TextController',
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
                        color: widget!.initialValueTextColor,
                        fontSize: valueOrDefault<double>(
                          widget!.initialValueTextSize,
                          16.0,
                        ),
                        letterSpacing: 0.0,
                      ),
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                  contentPadding: EdgeInsets.all(12.0),
                  prefixIcon: widget!.iconLeft,
                ),
                style: FlutterFlowTheme.of(context).labelLarge.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: widget!.initialValueTextColor,
                      fontSize: valueOrDefault<double>(
                        widget!.initialValueTextSize,
                        16.0,
                      ),
                      letterSpacing: 0.0,
                    ),
                textAlign: TextAlign.start,
                cursorColor: FlutterFlowTheme.of(context).primaryText,
                validator: _model.textField2TextControllerValidator
                    .asValidator(context),
              ),
            );
          }
        },
      ),
    );
  }
}
