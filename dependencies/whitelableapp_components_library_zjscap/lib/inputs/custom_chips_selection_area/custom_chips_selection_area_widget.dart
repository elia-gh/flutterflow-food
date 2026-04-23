import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'custom_chips_selection_area_model.dart';
export 'custom_chips_selection_area_model.dart';

class CustomChipsSelectionAreaWidget extends StatefulWidget {
  const CustomChipsSelectionAreaWidget({
    super.key,
    required this.labelText,
    required this.valueText,
    int? minLines,
    int? maxLines,
    double? height,
    this.chipOptions,
  })  : this.minLines = minLines ?? 1,
        this.maxLines = maxLines ?? 5,
        this.height = height ?? 150.0;

  final String? labelText;
  final String? valueText;
  final int minLines;
  final int maxLines;
  final double height;
  final List<String>? chipOptions;

  @override
  State<CustomChipsSelectionAreaWidget> createState() =>
      _CustomChipsSelectionAreaWidgetState();
}

class _CustomChipsSelectionAreaWidgetState
    extends State<CustomChipsSelectionAreaWidget> {
  late CustomChipsSelectionAreaModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CustomChipsSelectionAreaModel());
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
      height: widget!.height,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(12.0, 12.0, 0.0, 0.0),
            child: Text(
              valueOrDefault<String>(
                widget!.labelText,
                'Feedback',
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    color: FlutterFlowTheme.of(context).textSecondary,
                    fontSize: 12.0,
                    letterSpacing: 0.0,
                  ),
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(12.0, 20.0, 12.0, 0.0),
            child: FlutterFlowChoiceChips(
              options:
                  widget!.chipOptions!.map((label) => ChipData(label)).toList(),
              onChanged: (val) => safeSetState(
                  () => _model.choiceChipsValue = val?.firstOrNull),
              selectedChipStyle: ChipStyle(
                backgroundColor: FlutterFlowTheme.of(context).buttonPrimary1,
                textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: FlutterFlowTheme.of(context).info,
                      letterSpacing: 0.0,
                    ),
                iconColor: Color(0x00000000),
                iconSize: 24.0,
                labelPadding:
                    EdgeInsetsDirectional.fromSTEB(12.0, 4.0, 12.0, 4.0),
                elevation: 0.0,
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
                elevation: 0.0,
                borderColor: FlutterFlowTheme.of(context).strokeSecondary,
                borderWidth: 1.0,
                borderRadius: BorderRadius.circular(58.0),
              ),
              chipSpacing: 10.0,
              rowSpacing: 10.0,
              multiselect: false,
              alignment: WrapAlignment.start,
              controller: _model.choiceChipsValueController ??=
                  FormFieldController<List<String>>(
                [],
              ),
              wrapped: true,
            ),
          ),
        ],
      ),
    );
  }
}
