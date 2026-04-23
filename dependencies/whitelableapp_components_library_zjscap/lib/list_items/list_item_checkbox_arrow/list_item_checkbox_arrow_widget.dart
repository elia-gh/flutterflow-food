import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'list_item_checkbox_arrow_model.dart';
export 'list_item_checkbox_arrow_model.dart';

class ListItemCheckboxArrowWidget extends StatefulWidget {
  const ListItemCheckboxArrowWidget({
    super.key,
    required this.listItem,
    bool? checkboxInitialValue,
    required this.checkedColor,
    required this.checkboxBorderColor,
  }) : this.checkboxInitialValue = checkboxInitialValue ?? false;

  final String? listItem;
  final bool checkboxInitialValue;
  final Color? checkedColor;
  final Color? checkboxBorderColor;

  @override
  State<ListItemCheckboxArrowWidget> createState() =>
      _ListItemCheckboxArrowWidgetState();
}

class _ListItemCheckboxArrowWidgetState
    extends State<ListItemCheckboxArrowWidget> {
  late ListItemCheckboxArrowModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListItemCheckboxArrowModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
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
                    value: _model.checkboxValue ??= true,
                    onChanged: (newValue) async {
                      safeSetState(() => _model.checkboxValue = newValue!);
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
                        color: FlutterFlowTheme.of(context).textSecondary,
                        fontSize: 16.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.normal,
                      ),
                ),
              ].divide(SizedBox(width: 8.0)),
            ),
            Icon(
              Icons.keyboard_arrow_up,
              color: FlutterFlowTheme.of(context).iconSecondaryColor,
              size: 20.0,
            ),
          ],
        ),
        Divider(
          thickness: 1.0,
          color: FlutterFlowTheme.of(context).strokeSecondary,
        ),
      ],
    );
  }
}
