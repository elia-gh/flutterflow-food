import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'tertiary_link_button_with_icon_model.dart';
export 'tertiary_link_button_with_icon_model.dart';

class TertiaryLinkButtonWithIconWidget extends StatefulWidget {
  const TertiaryLinkButtonWithIconWidget({
    super.key,
    this.buttonWidth,
    this.buttonHeight,
    this.buttonName,
    this.isDisabled,
    int? buttonFontSize,
    this.onTap,
  }) : this.buttonFontSize = buttonFontSize ?? 16;

  final double? buttonWidth;
  final double? buttonHeight;
  final String? buttonName;
  final bool? isDisabled;
  final int buttonFontSize;
  final Future Function()? onTap;

  @override
  State<TertiaryLinkButtonWithIconWidget> createState() =>
      _TertiaryLinkButtonWithIconWidgetState();
}

class _TertiaryLinkButtonWithIconWidgetState
    extends State<TertiaryLinkButtonWithIconWidget> {
  late TertiaryLinkButtonWithIconModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TertiaryLinkButtonWithIconModel());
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
                child: Text(
                  valueOrDefault<String>(
                    widget!.buttonName,
                    'Link Button',
                  ),
                  style: FlutterFlowTheme.of(context).bodyLarge.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        color: FlutterFlowTheme.of(context).secondaryText,
                        letterSpacing: 0.0,
                      ),
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: FlutterFlowTheme.of(context).textSecondary,
                size: 16.0,
              ),
            ].divide(SizedBox(width: 4.0)),
          ),
        ),
      ),
    );
  }
}
