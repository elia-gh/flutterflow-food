import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'list_item_checkbox_circle_model.dart';
export 'list_item_checkbox_circle_model.dart';

class ListItemCheckboxCircleWidget extends StatefulWidget {
  const ListItemCheckboxCircleWidget({
    super.key,
    required this.listItem,
    bool? checkboxInitialValue,
    required this.checkedColor,
    required this.checkboxBorderColor,
    this.image,
    this.listItemTextSize,
    this.textColor,
    this.dividerColor,
  }) : this.checkboxInitialValue = checkboxInitialValue ?? false;

  final String? listItem;
  final bool checkboxInitialValue;
  final Color? checkedColor;
  final Color? checkboxBorderColor;
  final String? image;
  final double? listItemTextSize;
  final Color? textColor;
  final Color? dividerColor;

  @override
  State<ListItemCheckboxCircleWidget> createState() =>
      _ListItemCheckboxCircleWidgetState();
}

class _ListItemCheckboxCircleWidgetState
    extends State<ListItemCheckboxCircleWidget> {
  late ListItemCheckboxCircleModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListItemCheckboxCircleModel());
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
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  width: 40.0,
                  height: 40.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 4.0,
                        color: FlutterFlowTheme.of(context).dropShadowM,
                        offset: Offset(
                          2.0,
                          2.0,
                        ),
                      )
                    ],
                    borderRadius: BorderRadius.circular(100.0),
                    border: Border.all(
                      color: FlutterFlowTheme.of(context).strokeSecondary,
                    ),
                  ),
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Container(
                    width: 35.0,
                    height: 35.0,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                    ),
                    child: Image.network(
                      valueOrDefault<String>(
                        widget!.image,
                        'https://i.pinimg.com/736x/05/b4/fb/05b4fbc3f169175e6deb97b3977175b6.jpg',
                      ),
                      fit: BoxFit.cover,
                    ),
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
                        color: widget!.textColor,
                        fontSize: widget!.listItemTextSize,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.normal,
                      ),
                ),
              ].divide(SizedBox(width: 8.0)),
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
          ],
        ),
        Divider(
          thickness: 1.0,
          color: widget!.dividerColor,
        ),
      ].divide(SizedBox(height: 1.0)),
    );
  }
}
