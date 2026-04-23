import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'chip_selection_model.dart';
export 'chip_selection_model.dart';

class ChipSelectionWidget extends StatefulWidget {
  const ChipSelectionWidget({
    super.key,
    required this.labelText,
    this.chipOptions,
    this.bgColor,
    this.initialValueChips,
  });

  final String? labelText;
  final List<String>? chipOptions;
  final Color? bgColor;
  final List<String>? initialValueChips;

  @override
  State<ChipSelectionWidget> createState() => _ChipSelectionWidgetState();
}

class _ChipSelectionWidgetState extends State<ChipSelectionWidget> {
  late ChipSelectionModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChipSelectionModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: widget!.bgColor,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokeSecondary,
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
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
                    color: FlutterFlowTheme.of(context).textSecondary,
                    fontSize: 12.0,
                    letterSpacing: 0.0,
                  ),
            ),
            FlutterFlowChoiceChips(
              options:
                  widget!.chipOptions!.map((label) => ChipData(label)).toList(),
              onChanged: (val) =>
                  safeSetState(() => _model.choiceChipsValues = val),
              selectedChipStyle: ChipStyle(
                backgroundColor: FlutterFlowTheme.of(context).buttonPrimary1,
                textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: FlutterFlowTheme.of(context).info,
                      letterSpacing: 0.0,
                    ),
                iconColor: FlutterFlowTheme.of(context).secondaryBackground,
                iconSize: 0.0,
                labelPadding:
                    EdgeInsetsDirectional.fromSTEB(12.0, 4.0, 12.0, 4.0),
                elevation: 1.0,
                borderColor: FlutterFlowTheme.of(context).buttonPrimary1,
                borderWidth: 1.0,
                borderRadius: BorderRadius.circular(24.0),
              ),
              unselectedChipStyle: ChipStyle(
                backgroundColor:
                    FlutterFlowTheme.of(context).secondaryBackground,
                textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: FlutterFlowTheme.of(context).textPrimary,
                      letterSpacing: 0.0,
                    ),
                iconColor: Color(0x00000000),
                iconSize: 24.0,
                labelPadding:
                    EdgeInsetsDirectional.fromSTEB(12.0, 4.0, 12.0, 4.0),
                elevation: 1.0,
                borderColor: FlutterFlowTheme.of(context).strokeSecondary,
                borderWidth: 1.0,
                borderRadius: BorderRadius.circular(58.0),
              ),
              chipSpacing: 10.0,
              rowSpacing: 10.0,
              multiselect: true,
              initialized: _model.choiceChipsValues != null,
              alignment: WrapAlignment.start,
              controller: _model.choiceChipsValueController ??=
                  FormFieldController<List<String>>(
                widget!.initialValueChips,
              ),
              wrapped: true,
            ),
          ].divide(SizedBox(height: 8.0)),
        ),
      ),
    );
  }
}
