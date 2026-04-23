import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'list_item_checkbox_custom_model.dart';
export 'list_item_checkbox_custom_model.dart';

class ListItemCheckboxCustomWidget extends StatefulWidget {
  const ListItemCheckboxCustomWidget({
    super.key,
    required this.listItem,
    required this.checkedColor,
    required this.checkboxBorderColor,
    Color? textColor,
    int? textFontSize,
    bool? showDivider,
    this.subtext,
    this.subtextSize,
    this.subtextColor,
    bool? hasSubtext,
    required this.onToggleOn,
    required this.onToggleOff,
  })  : this.textColor = textColor ?? const Color(0xFF182248),
        this.textFontSize = textFontSize ?? 14,
        this.showDivider = showDivider ?? false,
        this.hasSubtext = hasSubtext ?? false;

  final String? listItem;
  final Color? checkedColor;
  final Color? checkboxBorderColor;
  final Color textColor;
  final int textFontSize;
  final bool showDivider;
  final String? subtext;
  final double? subtextSize;
  final Color? subtextColor;
  final bool hasSubtext;
  final Future Function()? onToggleOn;
  final Future Function()? onToggleOff;

  @override
  State<ListItemCheckboxCustomWidget> createState() =>
      _ListItemCheckboxCustomWidgetState();
}

class _ListItemCheckboxCustomWidgetState
    extends State<ListItemCheckboxCustomWidget> {
  late ListItemCheckboxCustomModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListItemCheckboxCustomModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      valueOrDefault<String>(
                        widget!.listItem,
                        'List Item',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: valueOrDefault<Color>(
                              widget!.textColor,
                              FlutterFlowTheme.of(context).textPrimary,
                            ),
                            fontSize: valueOrDefault<double>(
                              widget!.textFontSize.toDouble(),
                              14.0,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                    if (widget!.hasSubtext)
                      Text(
                        valueOrDefault<String>(
                          widget!.subtext,
                          'Subtext',
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: valueOrDefault<Color>(
                                widget!.subtextColor,
                                FlutterFlowTheme.of(context).textSecondary,
                              ),
                              fontSize: valueOrDefault<double>(
                                widget!.subtextSize,
                                16.0,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.normal,
                            ),
                      ),
                  ].divide(SizedBox(height: 2.0)),
                ),
              ),
              Container(
                width: 40.0,
                height: 40.0,
                decoration: BoxDecoration(),
                child: Builder(
                  builder: (context) {
                    if (_model.checkboxValue == true) {
                      return InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          _model.checkboxValue = false;
                          safeSetState(() {});
                          await widget.onToggleOff?.call();
                        },
                        child: Icon(
                          Icons.check_box_rounded,
                          color: widget!.checkedColor,
                          size: 24.0,
                        ),
                      );
                    } else {
                      return InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          _model.checkboxValue = true;
                          safeSetState(() {});
                          await widget.onToggleOn?.call();
                        },
                        child: Icon(
                          Icons.check_box_outline_blank_rounded,
                          color: widget!.checkboxBorderColor,
                          size: 24.0,
                        ),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
        if (widget!.showDivider)
          Divider(
            height: 1.0,
            thickness: 1.0,
            color: FlutterFlowTheme.of(context).strokeSecondary,
          ),
      ].divide(SizedBox(height: 10.0)),
    );
  }
}
