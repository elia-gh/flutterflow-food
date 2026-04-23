import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'text_field_password_model.dart';
export 'text_field_password_model.dart';

class TextFieldPasswordWidget extends StatefulWidget {
  const TextFieldPasswordWidget({
    super.key,
    this.hintText,
    this.textSize,
    this.hintTextColor,
    this.textColor,
    this.bgColor,
    this.width,
    this.labelText,
    this.labelTextColor,
    this.borderColor,
    this.initialValue,
    this.height,
    bool? isBGGradient,
    this.bgGradient1,
    this.bgGradient2,
    bool? isEdit,
    this.maxLines,
    this.onChange,
  })  : this.isBGGradient = isBGGradient ?? false,
        this.isEdit = isEdit ?? false;

  final String? hintText;
  final double? textSize;
  final Color? hintTextColor;
  final Color? textColor;
  final Color? bgColor;
  final double? width;
  final String? labelText;
  final Color? labelTextColor;
  final Color? borderColor;
  final String? initialValue;
  final double? height;
  final bool isBGGradient;
  final Color? bgGradient1;
  final Color? bgGradient2;
  final bool isEdit;
  final int? maxLines;
  final Future Function()? onChange;

  @override
  State<TextFieldPasswordWidget> createState() =>
      _TextFieldPasswordWidgetState();
}

class _TextFieldPasswordWidgetState extends State<TextFieldPasswordWidget> {
  late TextFieldPasswordModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TextFieldPasswordModel());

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
      height: widget!.height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            valueOrDefault<Color>(
              widget!.isBGGradient == true
                  ? widget!.bgGradient1
                  : Colors.transparent,
              Colors.transparent,
            ),
            valueOrDefault<Color>(
              widget!.isBGGradient == true
                  ? widget!.bgGradient2
                  : Colors.transparent,
              Colors.transparent,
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
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(12.0, 10.0, 0.0, 0.0),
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
                  () async {
                    await widget.onChange?.call();
                  },
                ),
                autofocus: false,
                readOnly: !widget!.isEdit,
                obscureText: !_model.passwordVisibility,
                decoration: InputDecoration(
                  isDense: true,
                  hintText: widget!.hintText,
                  hintStyle: FlutterFlowTheme.of(context).labelMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        color: valueOrDefault<Color>(
                          widget!.hintTextColor,
                          FlutterFlowTheme.of(context).textSecondary,
                        ),
                        fontSize: 12.0,
                        letterSpacing: 0.0,
                      ),
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                  hoverColor: Colors.transparent,
                  suffixIcon: InkWell(
                    onTap: () async {
                      safeSetState(() => _model.passwordVisibility =
                          !_model.passwordVisibility);
                    },
                    focusNode: FocusNode(skipTraversal: true),
                    child: Icon(
                      _model.passwordVisibility
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: FlutterFlowTheme.of(context).textSecondary,
                      size: 16.0,
                    ),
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
                      fontWeight: FontWeight.w500,
                    ),
                keyboardType: TextInputType.visiblePassword,
                cursorColor: FlutterFlowTheme.of(context).primaryText,
                enableInteractiveSelection: true,
                validator: _model.textControllerValidator.asValidator(context),
              ),
            ),
          ].divide(SizedBox(height: 1.0)),
        ),
      ),
    );
  }
}
