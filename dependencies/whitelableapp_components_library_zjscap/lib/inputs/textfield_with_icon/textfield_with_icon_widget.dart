import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'textfield_with_icon_model.dart';
export 'textfield_with_icon_model.dart';

class TextfieldWithIconWidget extends StatefulWidget {
  const TextfieldWithIconWidget({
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
    this.containerBGColor,
    this.containerRadius,
    this.containerBorderPx,
    this.containerBorderColor,
    this.containerPadding,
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
  final Color? containerBGColor;
  final double? containerRadius;
  final double? containerBorderPx;
  final Color? containerBorderColor;
  final double? containerPadding;

  @override
  State<TextfieldWithIconWidget> createState() =>
      _TextfieldWithIconWidgetState();
}

class _TextfieldWithIconWidgetState extends State<TextfieldWithIconWidget> {
  late TextfieldWithIconModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TextfieldWithIconModel());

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
      decoration: BoxDecoration(
        color: valueOrDefault<Color>(
          widget!.containerBGColor,
          FlutterFlowTheme.of(context).bGSubcardPrimary,
        ),
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.containerRadius,
          18.0,
        )),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.containerBorderColor,
            FlutterFlowTheme.of(context).strokePrimary,
          ),
          width: valueOrDefault<double>(
            widget!.containerBorderPx,
            2.0,
          ),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(valueOrDefault<double>(
          widget!.containerPadding,
          8.0,
        )),
        child: Container(
          height: valueOrDefault<double>(
            widget!.height,
            44.0,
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
              width: 2.0,
            ),
          ),
          alignment: AlignmentDirectional(0.0, 0.0),
          child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                wrapWithModel(
                  model: _model.iconButtonModel,
                  updateCallback: () => safeSetState(() {}),
                  child: IconButtonWidget(
                    buttonDiameter: 28.0,
                    borderColor:
                        FlutterFlowTheme.of(context).strokeButtonSecondary,
                    innerPadding: 2.0,
                    isGradient: true,
                    buttonIcon: widget!.iconLeft,
                    gradientColor1: FlutterFlowTheme.of(context).bGCardPrimary1,
                    gradientColor2: FlutterFlowTheme.of(context).bGCardPrimary2,
                    isDisabled: false,
                    onTapAction: () async {},
                  ),
                ),
                Expanded(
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
                      isDense: true,
                      hintText: widget!.hintText,
                      hintStyle: FlutterFlowTheme.of(context)
                          .labelLarge
                          .override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: valueOrDefault<Color>(
                              widget!.hintTextColor,
                              FlutterFlowTheme.of(context).textSecondary,
                            ),
                            fontSize: valueOrDefault<double>(
                              widget!.hintTextSize,
                              14.0,
                            ),
                            letterSpacing: 0.0,
                          ),
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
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
                    validator:
                        _model.textControllerValidator.asValidator(context),
                  ),
                ),
              ].divide(SizedBox(width: 8.0)),
            ),
          ),
        ),
      ),
    );
  }
}
