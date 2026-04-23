import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'milestone_input_model.dart';
export 'milestone_input_model.dart';

class MilestoneInputWidget extends StatefulWidget {
  const MilestoneInputWidget({
    super.key,
    this.width,
    this.height,
    this.bgRadius,
    this.hintText,
    this.hintTextSize,
    this.hintTextColor,
    this.iconLeft,
    this.iconRight,
    this.borderColor,
    this.padding,
    this.textSize,
    this.textColor,
    this.textValue,
    bool? isReadOnly,
    this.leftIconAction,
    this.rightIconAction,
    this.bgColor1,
    this.bgColor2,
  }) : this.isReadOnly = isReadOnly ?? false;

  final double? width;
  final double? height;
  final double? bgRadius;
  final String? hintText;
  final double? hintTextSize;
  final Color? hintTextColor;
  final Widget? iconLeft;
  final Widget? iconRight;
  final Color? borderColor;
  final double? padding;
  final double? textSize;
  final Color? textColor;
  final String? textValue;
  final bool isReadOnly;
  final Future Function()? leftIconAction;
  final Future Function()? rightIconAction;
  final Color? bgColor1;
  final Color? bgColor2;

  @override
  State<MilestoneInputWidget> createState() => _MilestoneInputWidgetState();
}

class _MilestoneInputWidgetState extends State<MilestoneInputWidget> {
  late MilestoneInputModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MilestoneInputModel());

    _model.textController ??= TextEditingController(text: widget!.textValue);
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
      width: widget!.width,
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
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.bgRadius,
          15.0,
        )),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.borderColor,
            Color(0x80FFFFFF),
          ),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(valueOrDefault<double>(
          widget!.padding,
          16.0,
        )),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: TextFormField(
                controller: _model.textController,
                focusNode: _model.textFieldFocusNode,
                onChanged: (_) => EasyDebounce.debounce(
                  '_model.textController',
                  Duration(milliseconds: 0),
                  () => safeSetState(() {}),
                ),
                autofocus: false,
                readOnly: widget!.isReadOnly,
                obscureText: false,
                decoration: InputDecoration(
                  isDense: true,
                  labelStyle: FlutterFlowTheme.of(context).labelMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        letterSpacing: 0.0,
                      ),
                  hintStyle: FlutterFlowTheme.of(context).labelMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        color: valueOrDefault<Color>(
                          widget!.hintTextColor,
                          FlutterFlowTheme.of(context).textSecondary,
                        ),
                        fontSize: valueOrDefault<double>(
                          widget!.hintTextSize,
                          16.0,
                        ),
                        letterSpacing: 0.0,
                        lineHeight: 1.0,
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
                        widget!.textColor,
                        FlutterFlowTheme.of(context).textPrimary,
                      ),
                      fontSize: valueOrDefault<double>(
                        widget!.textSize,
                        16.0,
                      ),
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.normal,
                      lineHeight: 1.5,
                    ),
                cursorColor: FlutterFlowTheme.of(context).primaryText,
                enableInteractiveSelection: true,
                validator: _model.textControllerValidator.asValidator(context),
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    await widget.leftIconAction?.call();
                  },
                  child: widget!.iconLeft!,
                ),
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    await widget.rightIconAction?.call();
                  },
                  child: widget!.iconRight!,
                ),
              ].divide(SizedBox(width: 16.0)),
            ),
          ].divide(SizedBox(width: 4.0)),
        ),
      ),
    );
  }
}
