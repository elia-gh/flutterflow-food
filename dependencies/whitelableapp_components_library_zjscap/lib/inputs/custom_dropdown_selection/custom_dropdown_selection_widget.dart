import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'custom_dropdown_selection_model.dart';
export 'custom_dropdown_selection_model.dart';

class CustomDropdownSelectionWidget extends StatefulWidget {
  const CustomDropdownSelectionWidget({
    super.key,
    String? label,
    required this.options,
    String? hintText,
    this.selectedValue,
    required this.width,
  })  : this.label = label ?? 'Label',
        this.hintText = hintText ?? 'Select...';

  final String label;
  final List<String>? options;
  final String hintText;
  final String? selectedValue;
  final double? width;

  @override
  State<CustomDropdownSelectionWidget> createState() =>
      _CustomDropdownSelectionWidgetState();
}

class _CustomDropdownSelectionWidgetState
    extends State<CustomDropdownSelectionWidget> {
  late CustomDropdownSelectionModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CustomDropdownSelectionModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          width: widget!.width,
          child: Stack(
            children: [
              FlutterFlowDropDown<String>(
                controller: _model.dropDownValueController ??=
                    FormFieldController<String>(
                  _model.dropDownValue ??= widget!.selectedValue,
                ),
                options: widget!.options!,
                onChanged: (val) =>
                    safeSetState(() => _model.dropDownValue = val),
                width: widget!.width,
                height: 65.0,
                textStyle: FlutterFlowTheme.of(context).bodyLarge.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      letterSpacing: 0.0,
                    ),
                hintText: widget!.hintText,
                icon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: FlutterFlowTheme.of(context).secondaryText,
                  size: 24.0,
                ),
                fillColor: FlutterFlowTheme.of(context).secondaryBackground,
                elevation: 2.0,
                borderColor: Colors.transparent,
                borderWidth: 0.0,
                borderRadius: 12.0,
                margin: EdgeInsetsDirectional.fromSTEB(12.0, 12.0, 12.0, 0.0),
                hidesUnderline: true,
                isOverButton: false,
                isSearchable: false,
                isMultiSelect: false,
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(12.0, 7.0, 0.0, 0.0),
                child: Text(
                  widget!.label,
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        color: FlutterFlowTheme.of(context).textSecondary,
                        fontSize: 12.0,
                        letterSpacing: 0.0,
                      ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
