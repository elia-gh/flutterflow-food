import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'list_item_checkbox_border_model.dart';
export 'list_item_checkbox_border_model.dart';

class ListItemCheckboxBorderWidget extends StatefulWidget {
  const ListItemCheckboxBorderWidget({
    super.key,
    required this.listItem,
    bool? checkboxInitialValue,
    required this.checkedColor,
    required this.checkboxBorderColor,
    this.padding,
    this.containerBorderColor,
    this.onCheck,
  }) : this.checkboxInitialValue = checkboxInitialValue ?? false;

  final String? listItem;
  final bool checkboxInitialValue;
  final Color? checkedColor;
  final Color? checkboxBorderColor;
  final double? padding;
  final Color? containerBorderColor;
  final Future Function()? onCheck;

  @override
  State<ListItemCheckboxBorderWidget> createState() =>
      _ListItemCheckboxBorderWidgetState();
}

class _ListItemCheckboxBorderWidgetState
    extends State<ListItemCheckboxBorderWidget> {
  late ListItemCheckboxBorderModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListItemCheckboxBorderModel());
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
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.containerBorderColor,
            FlutterFlowTheme.of(context).strokeSecondary,
          ),
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(valueOrDefault<double>(
          widget!.padding,
          16.0,
        )),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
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
                  FlutterFlowTheme.of(context).strokeSecondary,
                ),
              ),
              child: Checkbox(
                value: _model.checkboxValue ??= false,
                onChanged: (newValue) async {
                  safeSetState(() => _model.checkboxValue = newValue!);
                  if (newValue!) {
                    await widget.onCheck?.call();
                  } else {
                    await widget.onCheck?.call();
                  }
                },
                side: (valueOrDefault<Color>(
                          widget!.checkboxBorderColor,
                          FlutterFlowTheme.of(context).strokeSecondary,
                        ) !=
                        null)
                    ? BorderSide(
                        width: 2,
                        color: valueOrDefault<Color>(
                          widget!.checkboxBorderColor,
                          FlutterFlowTheme.of(context).strokeSecondary,
                        )!,
                      )
                    : null,
                activeColor: valueOrDefault<Color>(
                  widget!.checkedColor,
                  FlutterFlowTheme.of(context).colorsBlue,
                ),
                checkColor: FlutterFlowTheme.of(context).info,
              ),
            ),
            Text(
              valueOrDefault<String>(
                widget!.listItem,
                'List Item',
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    color: FlutterFlowTheme.of(context).textPrimary,
                    fontSize: 16.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.normal,
                  ),
            ),
          ].divide(SizedBox(width: 14.0)),
        ),
      ),
    );
  }
}
