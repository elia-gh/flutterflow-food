import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'date_button_model.dart';
export 'date_button_model.dart';

class DateButtonWidget extends StatefulWidget {
  const DateButtonWidget({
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
    this.text,
    this.height,
    bool? isBGGradient,
    this.bgGradient1,
    this.bgGradient2,
    bool? isEdit,
    this.maxLines,
    this.onChange,
    this.icon,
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
  final String? text;
  final double? height;
  final bool isBGGradient;
  final Color? bgGradient1;
  final Color? bgGradient2;
  final bool isEdit;
  final int? maxLines;
  final Future Function()? onChange;
  final Widget? icon;

  @override
  State<DateButtonWidget> createState() => _DateButtonWidgetState();
}

class _DateButtonWidgetState extends State<DateButtonWidget> {
  late DateButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DateButtonModel());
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
              widget!.bgGradient1,
              FlutterFlowTheme.of(context).bGCardPrimary1,
            ),
            valueOrDefault<Color>(
              widget!.bgGradient2,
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
        padding: EdgeInsetsDirectional.fromSTEB(12.0, 8.0, 12.0, 8.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (widget!.text != null && widget!.text != '')
                    Text(
                      valueOrDefault<String>(
                        widget!.labelText,
                        'Start Date',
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
                  Text(
                    valueOrDefault<String>(
                      widget!.text != null && widget!.text != ''
                          ? widget!.text
                          : widget!.hintText,
                      'Date',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: widget!.text != null && widget!.text != ''
                              ? FlutterFlowTheme.of(context).textPrimary
                              : FlutterFlowTheme.of(context).textSecondary,
                          fontSize: widget!.textSize,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                ].divide(SizedBox(height: 1.0)),
              ),
            ),
            widget!.icon!,
          ],
        ),
      ),
    );
  }
}
