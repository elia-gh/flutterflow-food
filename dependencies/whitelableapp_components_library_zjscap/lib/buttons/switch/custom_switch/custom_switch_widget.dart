import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'custom_switch_model.dart';
export 'custom_switch_model.dart';

class CustomSwitchWidget extends StatefulWidget {
  const CustomSwitchWidget({
    super.key,
    this.onToggledOn,
    this.onToggledOff,
    bool? isDisabled,
  }) : this.isDisabled = isDisabled ?? false;

  final Future Function()? onToggledOn;
  final Future Function()? onToggledOff;
  final bool isDisabled;

  @override
  State<CustomSwitchWidget> createState() => _CustomSwitchWidgetState();
}

class _CustomSwitchWidgetState extends State<CustomSwitchWidget> {
  late CustomSwitchModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CustomSwitchModel());

    _model.switchValue = true;
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Switch.adaptive(
      value: _model.switchValue!,
      onChanged: widget!.isDisabled
          ? null
          : (newValue) async {
              safeSetState(() => _model.switchValue = newValue!);
              if (newValue!) {
                if (!widget!.isDisabled) {
                  await widget.onToggledOn?.call();
                }
              } else {
                if (!widget!.isDisabled) {
                  await widget.onToggledOff?.call();
                }
              }
            },
      activeColor: widget!.isDisabled
          ? FlutterFlowTheme.of(context).secondaryBackground
          : FlutterFlowTheme.of(context).iconDarkColor,
      activeTrackColor: widget!.isDisabled
          ? FlutterFlowTheme.of(context).iconTertiaryColor
          : FlutterFlowTheme.of(context).iconSecondary,
      inactiveTrackColor: widget!.isDisabled
          ? FlutterFlowTheme.of(context).secondaryBackground
          : FlutterFlowTheme.of(context).iconDisabledAlt,
      inactiveThumbColor: widget!.isDisabled
          ? FlutterFlowTheme.of(context).secondaryBackground
          : FlutterFlowTheme.of(context).iconDarkColor,
    );
  }
}
