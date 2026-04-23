import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'item_slider_button_model.dart';
export 'item_slider_button_model.dart';

class ItemSliderButtonWidget extends StatefulWidget {
  const ItemSliderButtonWidget({
    super.key,
    required this.icon,
    required this.label,
    required this.fontCololr,
    required this.fontSize,
  });

  final Widget? icon;
  final String? label;
  final Color? fontCololr;
  final double? fontSize;

  @override
  State<ItemSliderButtonWidget> createState() => _ItemSliderButtonWidgetState();
}

class _ItemSliderButtonWidgetState extends State<ItemSliderButtonWidget> {
  late ItemSliderButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ItemSliderButtonModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          widget!.icon!,
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
            child: Text(
              valueOrDefault<String>(
                widget!.label,
                '--',
              ),
              textAlign: TextAlign.center,
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    color: valueOrDefault<Color>(
                      widget!.fontCololr,
                      FlutterFlowTheme.of(context).secondaryText,
                    ),
                    fontSize: valueOrDefault<double>(
                      widget!.fontSize,
                      14.0,
                    ),
                    letterSpacing: 0.0,
                  ),
            ),
          ),
        ].divide(SizedBox(height: 4.0)),
      ),
    );
  }
}
