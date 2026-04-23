import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'secondary_link_button_model.dart';
export 'secondary_link_button_model.dart';

class SecondaryLinkButtonWidget extends StatefulWidget {
  const SecondaryLinkButtonWidget({
    super.key,
    this.buttonWidth,
    this.buttonHeight,
    this.buttonName,
    this.isDisabled,
    int? buttonFontSize,
    this.onTap,
    this.buttonTextColor,
  }) : this.buttonFontSize = buttonFontSize ?? 16;

  final double? buttonWidth;
  final double? buttonHeight;
  final String? buttonName;
  final bool? isDisabled;
  final int buttonFontSize;
  final Future Function()? onTap;
  final Color? buttonTextColor;

  @override
  State<SecondaryLinkButtonWidget> createState() =>
      _SecondaryLinkButtonWidgetState();
}

class _SecondaryLinkButtonWidgetState extends State<SecondaryLinkButtonWidget> {
  late SecondaryLinkButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SecondaryLinkButtonModel());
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
                  await launchURL('');
                },
                child: AnimatedDefaultTextStyle(
                  style: FlutterFlowTheme.of(context).bodyLarge.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        color: valueOrDefault<Color>(
                          widget!.buttonTextColor,
                          FlutterFlowTheme.of(context).textPrimary,
                        ),
                        fontSize: valueOrDefault<double>(
                          widget!.buttonFontSize.toDouble(),
                          16.0,
                        ),
                        letterSpacing: 0.0,
                      ),
                  duration: Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                  child: Text(
                    valueOrDefault<String>(
                      widget!.buttonName,
                      'Link Button',
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
