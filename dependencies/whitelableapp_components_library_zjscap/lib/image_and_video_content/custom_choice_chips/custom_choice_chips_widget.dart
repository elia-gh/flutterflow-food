import '/buttons/button/primary_button_dynamic/primary_button_dynamic_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'custom_choice_chips_model.dart';
export 'custom_choice_chips_model.dart';

class CustomChoiceChipsWidget extends StatefulWidget {
  const CustomChoiceChipsWidget({
    super.key,
    this.name,
    bool? value,
    this.onTap,
  }) : this.value = value ?? false;

  final String? name;
  final bool value;
  final Future Function()? onTap;

  @override
  State<CustomChoiceChipsWidget> createState() =>
      _CustomChoiceChipsWidgetState();
}

class _CustomChoiceChipsWidgetState extends State<CustomChoiceChipsWidget> {
  late CustomChoiceChipsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CustomChoiceChipsModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return wrapWithModel(
      model: _model.primaryButtonDynamicModel,
      updateCallback: () => safeSetState(() {}),
      child: PrimaryButtonDynamicWidget(
        isDisabled: false,
        px: 4.0,
        py: 4.0,
        color1: widget!.value
            ? FlutterFlowTheme.of(context).buttonPrimary1
            : FlutterFlowTheme.of(context).secondaryBackground,
        color2: widget!.value
            ? FlutterFlowTheme.of(context).buttonPrimary2
            : FlutterFlowTheme.of(context).secondaryBackground,
        textColor: widget!.value
            ? FlutterFlowTheme.of(context).secondaryBackground
            : FlutterFlowTheme.of(context).textPrimary,
        onTap: () async {
          await widget.onTap?.call();
        },
      ),
    );
  }
}
