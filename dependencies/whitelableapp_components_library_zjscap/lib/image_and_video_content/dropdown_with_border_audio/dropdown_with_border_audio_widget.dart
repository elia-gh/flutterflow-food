import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'dropdown_with_border_audio_model.dart';
export 'dropdown_with_border_audio_model.dart';

class DropdownWithBorderAudioWidget extends StatefulWidget {
  const DropdownWithBorderAudioWidget({
    super.key,
    String? label,
    required this.options,
    String? hintText,
    this.selectedValue,
    required this.width,
    this.icon,
    required this.onChange,
    this.optionValues,
    this.bgGradient1,
    this.bgGradient2,
  })  : this.label = label ?? 'Label',
        this.hintText = hintText ?? 'Select...';

  final String label;
  final List<String>? options;
  final String hintText;
  final String? selectedValue;
  final double? width;
  final Widget? icon;
  final Future Function()? onChange;
  final List<String>? optionValues;
  final Color? bgGradient1;
  final Color? bgGradient2;

  @override
  State<DropdownWithBorderAudioWidget> createState() =>
      _DropdownWithBorderAudioWidgetState();
}

class _DropdownWithBorderAudioWidgetState
    extends State<DropdownWithBorderAudioWidget> {
  late DropdownWithBorderAudioModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DropdownWithBorderAudioModel());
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
              widget!.bgGradient1,
              FlutterFlowTheme.of(context).bGCardPrimary1,
            ),
            valueOrDefault<Color>(
              widget!.bgGradient2,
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
            options: List<String>.from(widget!.optionValues!),
            optionLabels: widget!.options!,
            onChanged: (val) async {
              safeSetState(() => _model.dropDownValue = val);
              await widget.onChange?.call();
            },
            width: widget!.width,
            height: 60.0,
            menuOffset: Offset(0, 4.0),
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
