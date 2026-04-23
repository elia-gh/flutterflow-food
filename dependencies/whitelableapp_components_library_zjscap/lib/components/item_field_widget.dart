import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'item_field_model.dart';
export 'item_field_model.dart';

class ItemFieldWidget extends StatefulWidget {
  const ItemFieldWidget({
    super.key,
    this.containerWidth,
    this.containerBorderColor,
    this.textPadding,
    this.textSize,
    this.textColor,
    this.borderRadius,
    this.text,
    this.onTapAction,
  });

  final double? containerWidth;
  final Color? containerBorderColor;
  final double? textPadding;
  final double? textSize;
  final Color? textColor;
  final double? borderRadius;
  final String? text;
  final Future Function()? onTapAction;

  @override
  State<ItemFieldWidget> createState() => _ItemFieldWidgetState();
}

class _ItemFieldWidgetState extends State<ItemFieldWidget> {
  late ItemFieldModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ItemFieldModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        await widget.onTapAction?.call();
      },
      child: Container(
        width: widget!.containerWidth,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(valueOrDefault<double>(
            widget!.borderRadius,
            12.0,
          )),
          border: Border.all(
            color: valueOrDefault<Color>(
              widget!.containerBorderColor,
              FlutterFlowTheme.of(context).strokeButtonSecondary,
            ),
            width: 1.0,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(valueOrDefault<double>(
            widget!.textPadding,
            16.0,
          )),
          child: Text(
            valueOrDefault<String>(
              widget!.text,
              'Item Name',
            ),
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'SF Pro Display',
                  package: 'whitelableapp_components_library_zjscap',
                  color: valueOrDefault<Color>(
                    widget!.textColor,
                    FlutterFlowTheme.of(context).primaryText,
                  ),
                  fontSize: valueOrDefault<double>(
                    widget!.textSize,
                    16.0,
                  ),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.normal,
                ),
          ),
        ),
      ),
    );
  }
}
