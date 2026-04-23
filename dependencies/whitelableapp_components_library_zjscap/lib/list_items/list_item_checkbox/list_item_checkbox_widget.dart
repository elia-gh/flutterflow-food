import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'list_item_checkbox_model.dart';
export 'list_item_checkbox_model.dart';

class ListItemCheckboxWidget extends StatefulWidget {
  const ListItemCheckboxWidget({
    super.key,
    required this.listItem,
    bool? checkboxInitialValue,
    required this.checkedColor,
    required this.checkboxBorderColor,
    required this.onToggledOn,
    required this.onToggledOff,
    Color? textColor,
    int? textFontSize,
    bool? showDivider,
    this.subtext,
    this.subtextSize,
    this.subtextColor,
    bool? hasSubtext,
  })  : this.checkboxInitialValue = checkboxInitialValue ?? false,
        this.textColor = textColor ?? const Color(0xFF182248),
        this.textFontSize = textFontSize ?? 14,
        this.showDivider = showDivider ?? false,
        this.hasSubtext = hasSubtext ?? false;

  final String? listItem;
  final bool checkboxInitialValue;
  final Color? checkedColor;
  final Color? checkboxBorderColor;
  final Future Function()? onToggledOn;
  final Future Function()? onToggledOff;
  final Color textColor;
  final int textFontSize;
  final bool showDivider;
  final String? subtext;
  final double? subtextSize;
  final Color? subtextColor;
  final bool hasSubtext;

  @override
  State<ListItemCheckboxWidget> createState() => _ListItemCheckboxWidgetState();
}

class _ListItemCheckboxWidgetState extends State<ListItemCheckboxWidget> {
  late ListItemCheckboxModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListItemCheckboxModel());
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
              Theme(
                data: ThemeData(
                  checkboxTheme: CheckboxThemeData(
                    visualDensity: VisualDensity.compact,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6.0),
                    ),
                  ),
                  unselectedWidgetColor: valueOrDefault<Color>(
                    widget!.checkboxBorderColor,
                    FlutterFlowTheme.of(context).checkboxStroke,
                  ),
                ),
                child: Checkbox(
                  value: _model.checkboxValue ??= widget!.checkboxInitialValue,
                  onChanged: (newValue) async {
                    safeSetState(() => _model.checkboxValue = newValue!);
                    if (newValue!) {
                      await widget.onToggledOn?.call();
                    } else {
                      await widget.onToggledOff?.call();
                    }
                  },
                  side: (valueOrDefault<Color>(
                            widget!.checkboxBorderColor,
                            FlutterFlowTheme.of(context).checkboxStroke,
                          ) !=
                          null)
                      ? BorderSide(
                          width: 2,
                          color: valueOrDefault<Color>(
                            widget!.checkboxBorderColor,
                            FlutterFlowTheme.of(context).checkboxStroke,
                          )!,
                        )
                      : null,
                  activeColor: valueOrDefault<Color>(
                    widget!.checkedColor,
                    FlutterFlowTheme.of(context).buttonPrimaryDefault2,
                  ),
                  checkColor: FlutterFlowTheme.of(context).info,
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
