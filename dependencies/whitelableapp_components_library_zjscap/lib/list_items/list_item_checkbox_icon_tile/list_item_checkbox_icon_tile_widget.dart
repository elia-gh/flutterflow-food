import '/badges/dot_badge_dynamic_color/dot_badge_dynamic_color_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'list_item_checkbox_icon_tile_model.dart';
export 'list_item_checkbox_icon_tile_model.dart';

class ListItemCheckboxIconTileWidget extends StatefulWidget {
  const ListItemCheckboxIconTileWidget({
    super.key,
    this.label,
    bool? checkboxInitialValue,
    this.checkedColor,
    this.checkboxBorderColor,
    this.labelColor,
    this.labelSize,
    this.onToggleOn,
    this.onToggleOff,
    this.icon,
    bool? isCompleted,
    bool? isReviewed,
    this.badgeColor,
    this.badgeStatusColor,
  })  : this.checkboxInitialValue = checkboxInitialValue ?? false,
        this.isCompleted = isCompleted ?? false,
        this.isReviewed = isReviewed ?? false;

  final String? label;
  final bool checkboxInitialValue;
  final Color? checkedColor;
  final Color? checkboxBorderColor;
  final Color? labelColor;
  final double? labelSize;
  final Future Function()? onToggleOn;
  final Future Function()? onToggleOff;
  final Widget? icon;
  final bool isCompleted;
  final bool isReviewed;
  final Color? badgeColor;
  final Color? badgeStatusColor;

  @override
  State<ListItemCheckboxIconTileWidget> createState() =>
      _ListItemCheckboxIconTileWidgetState();
}

class _ListItemCheckboxIconTileWidgetState
    extends State<ListItemCheckboxIconTileWidget> {
  late ListItemCheckboxIconTileModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListItemCheckboxIconTileModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: () {
        if (widget!.isCompleted) {
          return 0.5;
        } else if (widget!.isReviewed) {
          return 0.5;
        } else {
          return 1.0;
        }
      }(),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              FlutterFlowTheme.of(context).bGCardPrimary1,
              FlutterFlowTheme.of(context).bGCardPrimary2
            ],
            stops: [0.0, 1.0],
            begin: AlignmentDirectional(0.0, -1.0),
            end: AlignmentDirectional(0, 1.0),
          ),
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: Color(0x4DFFFFFF),
            width: 1.0,
          ),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(16.0, 8.0, 16.0, 8.0),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Theme(
                      data: ThemeData(
                        checkboxTheme: CheckboxThemeData(
                          visualDensity: VisualDensity.compact,
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6.0),
                          ),
                        ),
                        unselectedWidgetColor: valueOrDefault<Color>(
                          widget!.checkboxBorderColor,
                          FlutterFlowTheme.of(context).gray300,
                        ),
                      ),
                      child: Checkbox(
                        value: _model.checkboxValue ??=
                            widget!.checkboxInitialValue,
                        onChanged: (newValue) async {
                          safeSetState(() => _model.checkboxValue = newValue!);
                          if (newValue!) {
                            await widget.onToggleOn?.call();
                          } else {
                            await widget.onToggleOff?.call();
                          }
                        },
                        side: (valueOrDefault<Color>(
                                  widget!.checkboxBorderColor,
                                  FlutterFlowTheme.of(context).gray300,
                                ) !=
                                null)
                            ? BorderSide(
                                width: 2,
                                color: valueOrDefault<Color>(
                                  widget!.checkboxBorderColor,
                                  FlutterFlowTheme.of(context).gray300,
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
                        widget!.label,
                        'label',
                      ).maybeHandleOverflow(
                        maxChars: 30,
                        replacement: '…',
                      ),
                      textAlign: TextAlign.start,
                      maxLines: 1,
                      style: FlutterFlowTheme.of(context).labelMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: valueOrDefault<Color>(
                              widget!.labelColor,
                              FlutterFlowTheme.of(context).textPrimary,
                            ),
                            fontSize: valueOrDefault<double>(
                              widget!.labelSize,
                              16.0,
                            ),
                            letterSpacing: 0.0,
                          ),
                    ),
                  ].divide(SizedBox(width: 10.0)),
                ),
              ),
              Stack(
                children: [
                  widget!.icon!,
                  if (widget!.isCompleted)
                    wrapWithModel(
                      model: _model.dotBadgeDynamicColorModel,
                      updateCallback: () => safeSetState(() {}),
                      child: DotBadgeDynamicColorWidget(
                        text: widget!.isCompleted ? 'Review' : 'Reviewed',
                        buttonColor: valueOrDefault<Color>(
                          widget!.badgeColor,
                          FlutterFlowTheme.of(context).bGCardPrimary1,
                        ),
                        textColor: valueOrDefault<Color>(
                          widget!.badgeStatusColor,
                          FlutterFlowTheme.of(context).success,
                        ),
                      ),
                    ),
                ],
              ),
            ].divide(SizedBox(width: 10.0)),
          ),
        ),
      ),
    );
  }
}
