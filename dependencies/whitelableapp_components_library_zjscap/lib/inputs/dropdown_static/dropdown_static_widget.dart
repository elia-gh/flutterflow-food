import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'dropdown_static_model.dart';
export 'dropdown_static_model.dart';

class DropdownStaticWidget extends StatefulWidget {
  const DropdownStaticWidget({
    super.key,
    this.initialText,
    this.textSize,
    this.textColor,
    this.bgColor,
    this.width,
    this.labelText,
    this.labelTextColor,
    this.borderColor,
    this.height,
    bool? isBGGradient,
    this.bgGradient1,
    this.bgGradient2,
    this.icon,
  }) : this.isBGGradient = isBGGradient ?? false;

  final String? initialText;
  final double? textSize;
  final Color? textColor;
  final Color? bgColor;
  final double? width;
  final String? labelText;
  final Color? labelTextColor;
  final Color? borderColor;
  final double? height;
  final bool isBGGradient;
  final Color? bgGradient1;
  final Color? bgGradient2;
  final Widget? icon;

  @override
  State<DropdownStaticWidget> createState() => _DropdownStaticWidgetState();
}

class _DropdownStaticWidgetState extends State<DropdownStaticWidget> {
  late DropdownStaticModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DropdownStaticModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget!.height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            valueOrDefault<Color>(
              widget!.isBGGradient == true
                  ? widget!.bgGradient1
                  : Colors.transparent,
              Colors.transparent,
            ),
            valueOrDefault<Color>(
              widget!.isBGGradient == true
                  ? widget!.bgGradient2
                  : Colors.transparent,
              Colors.transparent,
            )
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.borderColor,
            FlutterFlowTheme.of(context).strokeSecondary,
          ),
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    valueOrDefault<String>(
                      widget!.labelText,
                      'Label',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: widget!.labelTextColor,
                          fontSize: 12.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.normal,
                        ),
                  ),
                  Text(
                    valueOrDefault<String>(
                      widget!.initialText,
                      '--',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: widget!.textColor,
                          fontSize: widget!.textSize,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ],
              ),
            ),
            widget!.icon!,
          ].divide(SizedBox(width: 12.0)),
        ),
      ),
    );
  }
}
