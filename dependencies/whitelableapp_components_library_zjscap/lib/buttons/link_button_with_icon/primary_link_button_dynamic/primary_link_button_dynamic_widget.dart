import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'primary_link_button_dynamic_model.dart';
export 'primary_link_button_dynamic_model.dart';

class PrimaryLinkButtonDynamicWidget extends StatefulWidget {
  const PrimaryLinkButtonDynamicWidget({
    super.key,
    this.buttonName,
    this.isDisabled,
    int? buttonFontSize,
    this.onTap,
    this.buttonIcon,
    this.isDisabledIcon,
    this.textSize,
  }) : this.buttonFontSize = buttonFontSize ?? 16;

  final String? buttonName;
  final bool? isDisabled;
  final int buttonFontSize;
  final Future Function()? onTap;
  final Widget? buttonIcon;
  final bool? isDisabledIcon;
  final double? textSize;

  @override
  State<PrimaryLinkButtonDynamicWidget> createState() =>
      _PrimaryLinkButtonDynamicWidgetState();
}

class _PrimaryLinkButtonDynamicWidgetState
    extends State<PrimaryLinkButtonDynamicWidget> {
  late PrimaryLinkButtonDynamicModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PrimaryLinkButtonDynamicModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: valueOrDefault<double>(
        widget!.isDisabled! ? 0.5 : 1.0,
        1.0,
      ),
      child: InkWell(
        splashColor: Colors.transparent,
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: () async {
          if (!widget!.isDisabled!) {
            await widget.onTap?.call();
          }
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100.0),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  await widget.onTap?.call();
                },
                child: GradientText(
                  valueOrDefault<String>(
                    widget!.buttonName,
                    'Link Button',
                  ),
                  style: FlutterFlowTheme.of(context).labelLarge.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        fontSize: valueOrDefault<double>(
                          widget!.textSize,
                          16.0,
                        ),
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w500,
                      ),
                  colors: [
                    FlutterFlowTheme.of(context).buttonPrimary1,
                    FlutterFlowTheme.of(context).buttonPrimary2
                  ],
                  gradientDirection: GradientDirection.ltr,
                  gradientType: GradientType.linear,
                ),
              ),
              if (!widget!.isDisabledIcon!) widget!.buttonIcon!,
            ].divide(SizedBox(width: 4.0)),
          ),
        ),
      ),
    );
  }
}
