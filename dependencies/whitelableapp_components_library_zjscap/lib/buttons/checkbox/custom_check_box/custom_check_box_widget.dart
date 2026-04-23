import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'custom_check_box_model.dart';
export 'custom_check_box_model.dart';

class CustomCheckBoxWidget extends StatefulWidget {
  const CustomCheckBoxWidget({
    super.key,
    bool? isDisabled,
    this.onToggledOn,
    this.onToggledOff,
  }) : this.isDisabled = isDisabled ?? false;

  final bool isDisabled;
  final Future Function()? onToggledOn;
  final Future Function()? onToggledOff;

  @override
  State<CustomCheckBoxWidget> createState() => _CustomCheckBoxWidgetState();
}

class _CustomCheckBoxWidgetState extends State<CustomCheckBoxWidget> {
  late CustomCheckBoxModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CustomCheckBoxModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        checkboxTheme: CheckboxThemeData(
          visualDensity: VisualDensity.compact,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6.0),
          ),
        ),
      ),
      child: Checkbox(
        value: _model.checkboxValue ??= true,
        onChanged: widget!.isDisabled
            ? null
            : (newValue) async {
                safeSetState(() => _model.checkboxValue = newValue!);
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
        activeColor: FlutterFlowTheme.of(context).buttonPrimary1,
        checkColor: widget!.isDisabled
            ? FlutterFlowTheme.of(context).secondaryBackground
            : FlutterFlowTheme.of(context).info,
      ),
    );
  }
}
