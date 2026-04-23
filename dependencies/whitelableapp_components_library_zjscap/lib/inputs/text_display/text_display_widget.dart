import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'text_display_model.dart';
export 'text_display_model.dart';

class TextDisplayWidget extends StatefulWidget {
  const TextDisplayWidget({
    super.key,
    this.width,
    this.height,
    this.borderColor,
    this.text,
    this.textSize,
    this.textColor,
    this.padding,
    this.radius,
    this.hintText,
    this.hintTextColor,
    this.hintTextSize,
    bool? isReadOnly,
    this.onInput,
    this.bgColor1,
    this.bgColor2,
  }) : this.isReadOnly = isReadOnly ?? false;

  final double? width;
  final double? height;
  final Color? borderColor;
  final String? text;
  final double? textSize;
  final Color? textColor;
  final double? padding;
  final double? radius;
  final String? hintText;
  final Color? hintTextColor;
  final double? hintTextSize;
  final bool isReadOnly;
  final Future Function(String? text)? onInput;
  final Color? bgColor1;
  final Color? bgColor2;

  @override
  State<TextDisplayWidget> createState() => _TextDisplayWidgetState();
}

class _TextDisplayWidgetState extends State<TextDisplayWidget> {
  late TextDisplayModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TextDisplayModel());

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
      width: widget!.width,
      height: widget!.height,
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
          widget!.radius,
          12.0,
        )),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.borderColor,
            FlutterFlowTheme.of(context).strokeSecondary,
          ),
        ),
      ),
      alignment: AlignmentDirectional(-1.0, 0.0),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: TextFormField(
          controller: _model.textController,
          focusNode: _model.textFieldFocusNode,
          onChanged: (_) => EasyDebounce.debounce(
            '_model.textController',
            Duration(milliseconds: 0),
            () => safeSetState(() {}),
          ),
          onFieldSubmitted: (_) async {
            _model.text = _model.textController.text;
            safeSetState(() {});
            await widget.onInput?.call(
              _model.textController.text,
            );
            safeSetState(() {
              _model.textController?.clear();
            });
          },
          autofocus: false,
          readOnly: widget!.isReadOnly,
          obscureText: false,
          decoration: InputDecoration(
            isDense: true,
            hintText: valueOrDefault<String>(
              widget!.hintText,
              'Milestone name',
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
          ),
          style: FlutterFlowTheme.of(context).bodyMedium.override(
                fontFamily: 'SF Pro Display',
                package: 'whitelableapp_components_library_zjscap',
                color: valueOrDefault<Color>(
                  widget!.textColor,
                  FlutterFlowTheme.of(context).textPrimary,
                ),
                fontSize: widget!.textSize,
                letterSpacing: 0.0,
                fontWeight: FontWeight.normal,
              ),
          cursorColor: FlutterFlowTheme.of(context).primaryText,
          enableInteractiveSelection: true,
          validator: _model.textControllerValidator.asValidator(context),
        ),
      ),
    );
  }
}
