import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'vertical_custom_radio_model.dart';
export 'vertical_custom_radio_model.dart';

class VerticalCustomRadioWidget extends StatefulWidget {
  const VerticalCustomRadioWidget({
    super.key,
    required this.dataOptions,
    this.initialOption,
    this.isDisabled,
    double? optionHeight,
    required this.onSelected,
  }) : this.optionHeight = optionHeight ?? 32.0;

  final List<String>? dataOptions;
  final String? initialOption;
  final bool? isDisabled;
  final double optionHeight;
  final Future Function()? onSelected;

  @override
  State<VerticalCustomRadioWidget> createState() =>
      _VerticalCustomRadioWidgetState();
}

class _VerticalCustomRadioWidgetState extends State<VerticalCustomRadioWidget> {
  late VerticalCustomRadioModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => VerticalCustomRadioModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FlutterFlowRadioButton(
      options: widget!.dataOptions!.toList(),
      onChanged: widget!.isDisabled!
          ? null
          : (val) async {
              safeSetState(() {});
              if (!widget!.isDisabled!) {
                await widget.onSelected?.call();
              }
            },
      controller: _model.radioButtonValueController ??=
          FormFieldController<String>(null),
      optionHeight: widget!.optionHeight,
      textStyle: FlutterFlowTheme.of(context).labelMedium.override(
            fontFamily: 'SF Pro Display',
            package: 'whitelableapp_components_library_zjscap',
            letterSpacing: 0.0,
          ),
      selectedTextStyle: FlutterFlowTheme.of(context).bodyMedium.override(
            fontFamily: 'SF Pro Display',
            package: 'whitelableapp_components_library_zjscap',
            fontSize: 14.0,
            letterSpacing: 0.0,
          ),
      buttonPosition: RadioButtonPosition.left,
      direction: Axis.vertical,
      radioButtonColor: FlutterFlowTheme.of(context).buttonPrimary1,
      inactiveRadioButtonColor:
          FlutterFlowTheme.of(context).secondaryBackground,
      toggleable: false,
      horizontalAlignment: WrapAlignment.start,
      verticalAlignment: WrapCrossAlignment.start,
    );
  }
}
