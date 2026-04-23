import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'secondary_button_with_iconv2_model.dart';
export 'secondary_button_with_iconv2_model.dart';

class SecondaryButtonWithIconv2Widget extends StatefulWidget {
  const SecondaryButtonWithIconv2Widget({
    super.key,
    this.buttonName,
    this.isDisabled,
    int? buttonFontSize,
    this.onTap,
    this.dropShadow,
    this.buttonWidth,
    this.buttonHeight,
    this.icon,
    this.buttonFontColor,
    this.borderColor,
  }) : this.buttonFontSize = buttonFontSize ?? 16;

  final String? buttonName;
  final bool? isDisabled;
  final int buttonFontSize;
  final Future Function()? onTap;
  final Color? dropShadow;
  final double? buttonWidth;
  final double? buttonHeight;
  final Widget? icon;
  final Color? buttonFontColor;
  final Color? borderColor;

  @override
  State<SecondaryButtonWithIconv2Widget> createState() =>
      _SecondaryButtonWithIconv2WidgetState();
}

class _SecondaryButtonWithIconv2WidgetState
    extends State<SecondaryButtonWithIconv2Widget> {
  late SecondaryButtonWithIconv2Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SecondaryButtonWithIconv2Model());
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
      child: Container(
        width: widget!.buttonWidth,
        height: widget!.buttonHeight,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(58.0),
          border: Border.all(
            color: valueOrDefault<Color>(
              widget!.borderColor,
              FlutterFlowTheme.of(context).strokeSecondary,
            ),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(4.0),
          child: Container(
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).buttonSecondary,
              boxShadow: [
                BoxShadow(
                  blurRadius: 4.0,
                  color: valueOrDefault<Color>(
                    widget!.dropShadow,
                    FlutterFlowTheme.of(context).dropShadowS2,
                  ),
                  offset: Offset(
                    2.0,
                    2.0,
                  ),
                )
              ],
              borderRadius: BorderRadius.circular(58.0),
            ),
            child: FFButtonWidget(
              onPressed: widget!.isDisabled!
                  ? null
                  : () async {
                      await widget.onTap?.call();
                    },
              text: widget!.buttonName!,
              icon: widget!.icon,
              options: FFButtonOptions(
                padding: EdgeInsets.all(10.0),
                iconAlignment: IconAlignment.start,
                iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                color: Colors.transparent,
                textStyle: FlutterFlowTheme.of(context).labelLarge.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: valueOrDefault<Color>(
                        widget!.buttonFontColor,
                        FlutterFlowTheme.of(context).textPrimary,
                      ),
                      fontSize: widget!.buttonFontSize.toDouble(),
                      letterSpacing: 0.0,
                    ),
                elevation: 0.0,
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
