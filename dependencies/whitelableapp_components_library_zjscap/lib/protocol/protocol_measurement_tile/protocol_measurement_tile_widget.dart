import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'protocol_measurement_tile_model.dart';
export 'protocol_measurement_tile_model.dart';

class ProtocolMeasurementTileWidget extends StatefulWidget {
  const ProtocolMeasurementTileWidget({
    super.key,
    this.checkboxInitialValue,
    this.checkBorderColor,
    this.checkedColor,
    this.label,
    this.onToggleOn,
    this.onToggleOff,
  });

  final bool? checkboxInitialValue;
  final Color? checkBorderColor;
  final Color? checkedColor;
  final String? label;
  final Future Function()? onToggleOn;
  final Future Function()? onToggleOff;

  @override
  State<ProtocolMeasurementTileWidget> createState() =>
      _ProtocolMeasurementTileWidgetState();
}

class _ProtocolMeasurementTileWidgetState
    extends State<ProtocolMeasurementTileWidget> {
  late ProtocolMeasurementTileModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProtocolMeasurementTileModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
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
                unselectedWidgetColor: widget!.checkBorderColor,
              ),
              child: Checkbox(
                value: _model.checkboxValue ??= widget!.checkboxInitialValue!,
                onChanged: (newValue) async {
                  safeSetState(() => _model.checkboxValue = newValue!);
                  if (newValue!) {
                    await widget.onToggleOn?.call();
                  } else {
                    await widget.onToggleOff?.call();
                  }
                },
                side: (widget!.checkBorderColor != null)
                    ? BorderSide(
                        width: 2,
                        color: widget!.checkBorderColor!,
                      )
                    : null,
                activeColor: valueOrDefault<Color>(
                  widget!.checkedColor,
                  FlutterFlowTheme.of(context).buttonPrimary1,
                ),
                checkColor: FlutterFlowTheme.of(context).info,
              ),
            ),
            Text(
              valueOrDefault<String>(
                widget!.label,
                'label',
              ),
              style: FlutterFlowTheme.of(context).labelLarge.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    color: FlutterFlowTheme.of(context).secondaryText,
                    letterSpacing: 0.0,
                    lineHeight: 1.5,
                  ),
            ),
          ].divide(SizedBox(width: 8.0)),
        ),
        Divider(
          thickness: 1.0,
          color: FlutterFlowTheme.of(context).strokeSecondary,
        ),
      ],
    );
  }
}
