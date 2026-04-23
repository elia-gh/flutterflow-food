import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'levers_primary_round_button_model.dart';
export 'levers_primary_round_button_model.dart';

class LeversPrimaryRoundButtonWidget extends StatefulWidget {
  const LeversPrimaryRoundButtonWidget({
    super.key,
    this.buttonWidth,
    this.buttonHeight,
    this.isDisabled,
    this.buttonBorderColor,
    this.onTap,
    this.icon,
    this.buttonColor,
    this.buttonInnerBorderColor,
  });

  final double? buttonWidth;
  final double? buttonHeight;
  final bool? isDisabled;
  final Color? buttonBorderColor;
  final Future Function()? onTap;
  final Widget? icon;
  final Color? buttonColor;
  final Color? buttonInnerBorderColor;

  @override
  State<LeversPrimaryRoundButtonWidget> createState() =>
      _LeversPrimaryRoundButtonWidgetState();
}

class _LeversPrimaryRoundButtonWidgetState
    extends State<LeversPrimaryRoundButtonWidget> {
  late LeversPrimaryRoundButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LeversPrimaryRoundButtonModel());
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
        child: Stack(
          children: [
            Opacity(
              opacity: valueOrDefault<double>(
                widget!.isDisabled! ? 0.5 : 1.0,
                1.0,
              ),
              child: Container(
                width: valueOrDefault<double>(
                  widget!.buttonWidth,
                  44.0,
                ),
                height: valueOrDefault<double>(
                  widget!.buttonWidth,
                  44.0,
                ),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: valueOrDefault<Color>(
                      widget!.buttonBorderColor,
                      Color(0xFF6DAAFB),
                    ),
                  ),
                ),
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Padding(
                  padding: EdgeInsets.all(5.0),
                  child: Container(
                    width: 100.0,
                    height: 100.0,
                    decoration: BoxDecoration(
                      color: widget!.buttonColor,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: valueOrDefault<Color>(
                          widget!.buttonBorderColor,
                          Color(0xFF6DAAFB),
                        ),
                      ),
                    ),
                    child: Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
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
