import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'text_field_with_label_no_max_model.dart';
export 'text_field_with_label_no_max_model.dart';

class TextFieldWithLabelNoMaxWidget extends StatefulWidget {
  const TextFieldWithLabelNoMaxWidget({
    super.key,
    this.hintText,
    this.textSize,
    this.hintTextColor,
    this.textColor,
    this.width,
    this.labelText,
    this.labelTextColor,
    this.borderColor,
    this.initialValue,
    this.height,
    bool? isEdit,
    this.bgColor1,
    this.bgColor2,
  }) : this.isEdit = isEdit ?? false;

  final String? hintText;
  final double? textSize;
  final Color? hintTextColor;
  final Color? textColor;
  final double? width;
  final String? labelText;
  final Color? labelTextColor;
  final Color? borderColor;
  final String? initialValue;
  final double? height;
  final bool isEdit;
  final Color? bgColor1;
  final Color? bgColor2;

  @override
  State<TextFieldWithLabelNoMaxWidget> createState() =>
      _TextFieldWithLabelNoMaxWidgetState();
}

class _TextFieldWithLabelNoMaxWidgetState
    extends State<TextFieldWithLabelNoMaxWidget> {
  late TextFieldWithLabelNoMaxModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TextFieldWithLabelNoMaxModel());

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
      constraints: BoxConstraints(
        maxHeight: 120.0,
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
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.borderColor,
            FlutterFlowTheme.of(context).strokeSecondary,
          ),
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(10.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              valueOrDefault<String>(
                widget!.labelText,
                'Label',
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    color: widget!.labelTextColor,
                    fontSize: 12.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.normal,
                  ),
            ),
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
                readOnly: !widget!.isEdit,
                obscureText: false,
                decoration: InputDecoration(
                  isDense: true,
                  alignLabelWithHint: false,
                  hintText: widget!.hintText,
                  hintStyle: FlutterFlowTheme.of(context).labelMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        color: widget!.hintTextColor,
                        fontSize: widget!.textSize,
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
                      color: widget!.textColor,
                      fontSize: widget!.textSize,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w500,
                    ),
                maxLines: null,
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
