import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'dropdown_with_border_model.dart';
export 'dropdown_with_border_model.dart';

class DropdownWithBorderWidget extends StatefulWidget {
  const DropdownWithBorderWidget({
    super.key,
    String? label,
    required this.options,
    String? hintText,
    this.selectedValue,
    required this.width,
    this.icon,
    this.bgColor1,
    this.bgColor2,
    this.onSelected,
    this.optionLabels,
  })  : this.label = label ?? 'Label',
        this.hintText = hintText ?? 'Select...';

  final String label;
  final List<String>? options;
  final String hintText;
  final String? selectedValue;
  final double? width;
  final Widget? icon;
  final Color? bgColor1;
  final Color? bgColor2;
  final Future Function()? onSelected;
  final List<String>? optionLabels;

  @override
  State<DropdownWithBorderWidget> createState() =>
      _DropdownWithBorderWidgetState();
}

class _DropdownWithBorderWidgetState extends State<DropdownWithBorderWidget> {
  late DropdownWithBorderModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DropdownWithBorderModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget!.width,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            valueOrDefault<Color>(
              widget!.bgColor1,
              FlutterFlowTheme.of(context).bGCardPrimary1,
            ),
            valueOrDefault<Color>(
              widget!.bgColor2,
              FlutterFlowTheme.of(context).bGCardPrimary2,
            )
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokeSecondary,
          width: 1.0,
        ),
      ),
      child: Stack(
        children: [
          FlutterFlowDropDown<String>(
            controller: _model.dropDownValueController ??=
                FormFieldController<String>(
              _model.dropDownValue ??= widget!.selectedValue,
            ),
            options: List<String>.from(widget!.options!),
            optionLabels: widget!.optionLabels!,
            onChanged: (val) async {
              safeSetState(() => _model.dropDownValue = val);
              await widget.onSelected?.call();
            },
            width: widget!.width,
            height: 60.0,
            menuOffset: Offset(0, 1.0),
            textStyle: FlutterFlowTheme.of(context).bodyLarge.override(
                  fontFamily: 'SF Pro Display',
                  package: 'whitelableapp_components_library_zjscap',
                  color: FlutterFlowTheme.of(context).textPrimary,
                  letterSpacing: 0.0,
                ),
            icon: widget!.icon,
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
            padding: EdgeInsetsDirectional.fromSTEB(12.0, 10.0, 0.0, 0.0),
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
    );
  }
}
