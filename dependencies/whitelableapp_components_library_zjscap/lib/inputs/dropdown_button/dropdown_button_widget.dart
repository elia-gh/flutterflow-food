import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'dropdown_button_model.dart';
export 'dropdown_button_model.dart';

class DropdownButtonWidget extends StatefulWidget {
  const DropdownButtonWidget({
    super.key,
    String? text,
    this.width,
    this.icon,
    this.bgColor1,
    this.bgColor2,
    this.onTap,
    this.height,
  }) : this.text = text ?? 'Select...';

  final String text;
  final double? width;
  final Widget? icon;
  final Color? bgColor1;
  final Color? bgColor2;
  final Future Function()? onTap;
  final double? height;

  @override
  State<DropdownButtonWidget> createState() => _DropdownButtonWidgetState();
}

class _DropdownButtonWidgetState extends State<DropdownButtonWidget> {
  late DropdownButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DropdownButtonModel());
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
      children: [
        InkWell(
          splashColor: Colors.transparent,
          focusColor: Colors.transparent,
          hoverColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () async {
            await widget.onTap?.call();
          },
          child: Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  blurRadius: 4.0,
                  color: FlutterFlowTheme.of(context).dropShadowS2,
                  offset: Offset(
                    2.0,
                    2.0,
                  ),
                )
              ],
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
              borderRadius: BorderRadius.circular(58.0),
            ),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 12.0, 16.0, 12.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget!.text,
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                  widget!.icon!,
                ].divide(SizedBox(width: 4.0)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
