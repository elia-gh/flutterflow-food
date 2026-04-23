import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'list_item_radiobutton_model.dart';
export 'list_item_radiobutton_model.dart';

class ListItemRadiobuttonWidget extends StatefulWidget {
  const ListItemRadiobuttonWidget({
    super.key,
    this.selectedRadiobuttonInnerCircle,
    this.selectedRadiobuttonBorderColor,
    Color? labeltextColor,
    int? labeltextFontSize,
    bool? showDivider,
    String? optionLabel,
    this.onSelectOption,
    this.defaultRadiobuttonBorderColor,
    String? selectedFilterOption,
  })  : this.labeltextColor = labeltextColor ?? const Color(0xFF182248),
        this.labeltextFontSize = labeltextFontSize ?? 14,
        this.showDivider = showDivider ?? false,
        this.optionLabel = optionLabel ?? '\"\"',
        this.selectedFilterOption = selectedFilterOption ?? 'Recently Added';

  final Color? selectedRadiobuttonInnerCircle;
  final Color? selectedRadiobuttonBorderColor;
  final Color labeltextColor;
  final int labeltextFontSize;
  final bool showDivider;
  final String optionLabel;
  final Future Function()? onSelectOption;
  final Color? defaultRadiobuttonBorderColor;
  final String selectedFilterOption;

  @override
  State<ListItemRadiobuttonWidget> createState() =>
      _ListItemRadiobuttonWidgetState();
}

class _ListItemRadiobuttonWidgetState extends State<ListItemRadiobuttonWidget> {
  late ListItemRadiobuttonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListItemRadiobuttonModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.localSelectedFilterOption = widget!.selectedFilterOption;
      _model.localOptionLabel = widget!.optionLabel;
      safeSetState(() {});
    });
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
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
          child: InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () async {
              await widget.onSelectOption?.call();
              if (widget!.selectedFilterOption != _model.localOptionLabel) {
                _model.localSelectedFilterOption = null;
                safeSetState(() {});
              } else {
                _model.localSelectedFilterOption = widget!.optionLabel;
                safeSetState(() {});
              }
            },
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SelectionArea(
                    child: Text(
                  widget!.optionLabel,
                  style: FlutterFlowTheme.of(context).labelMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        color: valueOrDefault<Color>(
                          widget!.labeltextColor,
                          FlutterFlowTheme.of(context).textPrimary,
                        ),
                        fontSize: valueOrDefault<double>(
                          widget!.labeltextFontSize.toDouble(),
                          14.0,
                        ),
                        letterSpacing: 0.0,
                      ),
                )),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 8.0, 0.0),
                  child: Stack(
                    children: [
                      if (_model.localSelectedFilterOption ==
                          widget!.optionLabel)
                        Align(
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Container(
                            width: 20.0,
                            height: 20.0,
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: valueOrDefault<Color>(
                                  widget!.selectedRadiobuttonBorderColor,
                                  FlutterFlowTheme.of(context).buttonPrimary1,
                                ),
                                width: 1.0,
                              ),
                            ),
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Align(
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: Container(
                                width: 10.0,
                                height: 10.0,
                                decoration: BoxDecoration(
                                  color: valueOrDefault<Color>(
                                    widget!.selectedRadiobuttonInnerCircle,
                                    FlutterFlowTheme.of(context).buttonPrimary1,
                                  ),
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ),
                        ),
                      if (_model.localSelectedFilterOption !=
                          widget!.optionLabel)
                        Align(
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Container(
                            width: 20.0,
                            height: 20.0,
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: valueOrDefault<Color>(
                                  widget!.defaultRadiobuttonBorderColor,
                                  FlutterFlowTheme.of(context).strokeSecondary,
                                ),
                                width: 1.0,
                              ),
                            ),
                            alignment: AlignmentDirectional(0.0, 0.0),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        if (widget!.showDivider)
          Divider(
            thickness: 1.0,
            color: FlutterFlowTheme.of(context).strokeSecondary,
          ),
      ].divide(SizedBox(height: 12.0)),
    );
  }
}
