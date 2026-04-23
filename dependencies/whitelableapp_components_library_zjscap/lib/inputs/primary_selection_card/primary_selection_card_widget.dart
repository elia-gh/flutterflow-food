import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'primary_selection_card_model.dart';
export 'primary_selection_card_model.dart';

class PrimarySelectionCardWidget extends StatefulWidget {
  const PrimarySelectionCardWidget({
    super.key,
    required this.onTap,
    required this.title,
    required this.description,
    bool? isSelected,
  }) : this.isSelected = isSelected ?? false;

  final Future Function()? onTap;
  final String? title;
  final String? description;
  final bool isSelected;

  @override
  State<PrimarySelectionCardWidget> createState() =>
      _PrimarySelectionCardWidgetState();
}

class _PrimarySelectionCardWidgetState
    extends State<PrimarySelectionCardWidget> {
  late PrimarySelectionCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PrimarySelectionCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        await widget.onTap?.call();
        _model.isLocalSelected = !_model.isLocalSelected;
        safeSetState(() {});
      },
      child: Container(
        decoration: BoxDecoration(
          color: valueOrDefault<Color>(
            _model.isLocalSelected
                ? FlutterFlowTheme.of(context).secondaryBackground
                : Colors.transparent,
            FlutterFlowTheme.of(context).strokeSecondary,
          ),
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: valueOrDefault<Color>(
              _model.isLocalSelected
                  ? FlutterFlowTheme.of(context).buttonPrimary1
                  : FlutterFlowTheme.of(context).strokeSecondary,
              FlutterFlowTheme.of(context).strokeSecondary,
            ),
            width: 1.0,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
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
                  unselectedWidgetColor:
                      FlutterFlowTheme.of(context).buttonPrimary1,
                ),
                child: Checkbox(
                  value: _model.checkboxValue ??= false,
                  onChanged: (newValue) async {
                    safeSetState(() => _model.checkboxValue = newValue!);
                    if (newValue!) {
                      _model.isLocalSelected = !_model.isLocalSelected;
                      safeSetState(() {});
                    } else {
                      _model.isLocalSelected = !_model.isLocalSelected;
                      safeSetState(() {});
                    }
                  },
                  side: (FlutterFlowTheme.of(context).buttonPrimary1 != null)
                      ? BorderSide(
                          width: 2,
                          color: FlutterFlowTheme.of(context).buttonPrimary1!,
                        )
                      : null,
                  activeColor: FlutterFlowTheme.of(context).buttonPrimary1,
                  checkColor: FlutterFlowTheme.of(context).info,
                ),
              ),
              Container(
                width: 275.0,
                height: 62.0,
                decoration: BoxDecoration(
                  color: _model.isLocalSelected
                      ? FlutterFlowTheme.of(context).secondaryBackground
                      : FlutterFlowTheme.of(context).strokeSecondary,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        valueOrDefault<String>(
                          widget!.title,
                          'Title',
                        ),
                        style: FlutterFlowTheme.of(context).bodyLarge.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: FlutterFlowTheme.of(context).textPrimary,
                              letterSpacing: 0.0,
                            ),
                      ),
                      Text(
                        valueOrDefault<String>(
                          widget!.description,
                          'Description',
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: FlutterFlowTheme.of(context).secondaryText,
                              letterSpacing: 0.0,
                            ),
                      ),
                    ].divide(SizedBox(height: 12.0)),
                  ),
                ),
              ),
            ].divide(SizedBox(width: 12.0)),
          ),
        ),
      ),
    );
  }
}
