import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'tertiary_button_round_model.dart';
export 'tertiary_button_round_model.dart';

class TertiaryButtonRoundWidget extends StatefulWidget {
  const TertiaryButtonRoundWidget({
    super.key,
    this.buttonWidth,
    this.buttonHeight,
    this.isDisabled,
    Color? buttonBorderColor,
    this.onTap,
    this.icon,
  }) : this.buttonBorderColor = buttonBorderColor ?? const Color(0xFF6DAAFB);

  final double? buttonWidth;
  final double? buttonHeight;
  final bool? isDisabled;
  final Color buttonBorderColor;
  final Future Function()? onTap;
  final Widget? icon;

  @override
  State<TertiaryButtonRoundWidget> createState() =>
      _TertiaryButtonRoundWidgetState();
}

class _TertiaryButtonRoundWidgetState extends State<TertiaryButtonRoundWidget> {
  late TertiaryButtonRoundModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TertiaryButtonRoundModel());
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
        if (!widget!.isDisabled!) {
          await widget.onTap?.call();
        }
      },
      child: Container(
        width: valueOrDefault<double>(
          widget!.buttonWidth,
          50.0,
        ),
        height: valueOrDefault<double>(
          widget!.buttonHeight,
          50.0,
        ),
        child: Stack(
          alignment: AlignmentDirectional(0.0, 0.0),
          children: [
            Container(
              width: 100.0,
              height: 100.0,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).iconTertiaryColor,
                shape: BoxShape.circle,
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(1.0, 2.0, 0.0, 0.0),
                child: Container(
                  width: 100.0,
                  height: 100.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).iconTertiaryColor,
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 2.0,
                        color: Color(0x336C85A4),
                        offset: Offset(
                          -1.0,
                          -1.0,
                        ),
                        spreadRadius: 1.0,
                      )
                    ],
                    shape: BoxShape.circle,
                  ),
                  child: Align(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 2.0),
                      child: widget!.icon!,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
