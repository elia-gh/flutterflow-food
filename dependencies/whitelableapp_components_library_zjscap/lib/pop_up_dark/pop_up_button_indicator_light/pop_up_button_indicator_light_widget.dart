import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'pop_up_button_indicator_light_model.dart';
export 'pop_up_button_indicator_light_model.dart';

class PopUpButtonIndicatorLightWidget extends StatefulWidget {
  const PopUpButtonIndicatorLightWidget({
    super.key,
    Color? buttonBorder,
    required this.popUpIcon,
    double? buttonWidth,
    double? buttonHeight,
    required this.smallCircleColor,
    required this.smallCircleBorderColor,
    this.buttonGradientColor1,
    this.buttonGradientColor2,
  })  : this.buttonBorder = buttonBorder ?? const Color(0x1AFFFFFF),
        this.buttonWidth = buttonWidth ?? 64.0,
        this.buttonHeight = buttonHeight ?? 64.0;

  final Color buttonBorder;
  final Widget? popUpIcon;
  final double buttonWidth;
  final double buttonHeight;
  final Color? smallCircleColor;
  final Color? smallCircleBorderColor;
  final Color? buttonGradientColor1;
  final Color? buttonGradientColor2;

  @override
  State<PopUpButtonIndicatorLightWidget> createState() =>
      _PopUpButtonIndicatorLightWidgetState();
}

class _PopUpButtonIndicatorLightWidgetState
    extends State<PopUpButtonIndicatorLightWidget> {
  late PopUpButtonIndicatorLightModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PopUpButtonIndicatorLightModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      children: [
        Container(
          width: valueOrDefault<double>(
            widget!.buttonWidth,
            64.0,
          ),
          height: valueOrDefault<double>(
            widget!.buttonHeight,
            64.0,
          ),
          child: Stack(
            children: [
              Opacity(
                opacity: 0.5,
                child: Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Container(
                    width: 64.0,
                    height: 64.0,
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
                            widget!.buttonGradientColor1,
                            FlutterFlowTheme.of(context).bGCardPrimary1,
                          ),
                          valueOrDefault<Color>(
                            widget!.buttonGradientColor2,
                            FlutterFlowTheme.of(context).bGCardPrimary2,
                          )
                        ],
                        stops: [1.0, 1.0],
                        begin: AlignmentDirectional(0.0, -1.0),
                        end: AlignmentDirectional(0, 1.0),
                      ),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: valueOrDefault<Color>(
                          widget!.buttonBorder,
                          FlutterFlowTheme.of(context).bGCardSubcard1,
                        ),
                        width: 0.64,
                      ),
                    ),
                  ),
                ),
              ),
              Opacity(
                opacity: 0.2,
                child: Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Container(
                    width: 57.0,
                    height: 57.0,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: FlutterFlowTheme.of(context).iconTertiary,
                        width: 3.0,
                      ),
                    ),
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Padding(
                  padding: EdgeInsets.all(5.0),
                  child: Container(
                    width: 26.0,
                    height: 26.0,
                    decoration: BoxDecoration(
                      color: valueOrDefault<Color>(
                        widget!.smallCircleColor,
                        FlutterFlowTheme.of(context).progressAvoid,
                      ),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: valueOrDefault<Color>(
                          widget!.smallCircleBorderColor,
                          FlutterFlowTheme.of(context).progressAvoid,
                        ),
                        width: 1.0,
                      ),
                    ),
                    child: Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: widget!.popUpIcon!,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
