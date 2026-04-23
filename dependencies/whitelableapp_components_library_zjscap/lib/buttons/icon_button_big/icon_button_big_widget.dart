import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'icon_button_big_model.dart';
export 'icon_button_big_model.dart';

class IconButtonBigWidget extends StatefulWidget {
  const IconButtonBigWidget({
    super.key,
    this.buttonDiameter,
    this.outerBorderColor,
    this.buttonIcon,
    this.gradientColor1,
    this.gradientColor2,
    this.onTapAction,
    bool? isDisabled,
  }) : this.isDisabled = isDisabled ?? false;

  final double? buttonDiameter;
  final Color? outerBorderColor;
  final Widget? buttonIcon;
  final Color? gradientColor1;
  final Color? gradientColor2;
  final Future Function()? onTapAction;
  final bool isDisabled;

  @override
  State<IconButtonBigWidget> createState() => _IconButtonBigWidgetState();
}

class _IconButtonBigWidgetState extends State<IconButtonBigWidget> {
  late IconButtonBigModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => IconButtonBigModel());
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
        if (widget!.isDisabled == true) {
          return;
        }

        await widget.onTapAction?.call();
      },
      child: Container(
        width: valueOrDefault<double>(
          widget!.buttonDiameter,
          64.0,
        ),
        height: valueOrDefault<double>(
          widget!.buttonDiameter,
          64.0,
        ),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              blurRadius: 4.0,
              color: FlutterFlowTheme.of(context).dropShadowS2,
              offset: Offset(
                2.0,
                2.0,
              ),
              spreadRadius: 0.0,
            )
          ],
          gradient: LinearGradient(
            colors: [
              valueOrDefault<Color>(
                widget!.gradientColor1,
                FlutterFlowTheme.of(context).bGCardPrimary1,
              ),
              valueOrDefault<Color>(
                widget!.gradientColor2,
                FlutterFlowTheme.of(context).bGCardPrimary2,
              )
            ],
            stops: [0.0, 1.0],
            begin: AlignmentDirectional(0.0, -1.0),
            end: AlignmentDirectional(0, 1.0),
          ),
          shape: BoxShape.circle,
          border: Border.all(
            color: valueOrDefault<Color>(
              widget!.outerBorderColor,
              FlutterFlowTheme.of(context).strokeSecondary,
            ),
            width: 0.65,
          ),
        ),
        alignment: AlignmentDirectional(0.0, 0.0),
        child: Padding(
          padding: EdgeInsets.all(3.0),
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              color: Colors.transparent,
              shape: BoxShape.circle,
              border: Border.all(
                color: Color(0x34AFC7D9),
                width: 2.0,
              ),
            ),
            child: widget!.buttonIcon!,
          ),
        ),
      ),
    );
  }
}
