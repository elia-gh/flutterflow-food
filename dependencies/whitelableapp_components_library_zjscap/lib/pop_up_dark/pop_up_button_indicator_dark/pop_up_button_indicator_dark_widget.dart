import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'pop_up_button_indicator_dark_model.dart';
export 'pop_up_button_indicator_dark_model.dart';

class PopUpButtonIndicatorDarkWidget extends StatefulWidget {
  const PopUpButtonIndicatorDarkWidget({
    super.key,
    Color? container1Border,
    required this.popUpIcon,
    required this.warningCircleColor,
    required this.warningCircleBorderColor,
    required this.container1FillColor,
    required this.container2Border,
  }) : this.container1Border = container1Border ?? const Color(0x1AFFFFFF);

  final Color container1Border;
  final Widget? popUpIcon;
  final Color? warningCircleColor;
  final Color? warningCircleBorderColor;
  final Color? container1FillColor;
  final Color? container2Border;

  @override
  State<PopUpButtonIndicatorDarkWidget> createState() =>
      _PopUpButtonIndicatorDarkWidgetState();
}

class _PopUpButtonIndicatorDarkWidgetState
    extends State<PopUpButtonIndicatorDarkWidget> {
  late PopUpButtonIndicatorDarkModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PopUpButtonIndicatorDarkModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64.0,
      height: 64.0,
      child: Stack(
        children: [
          Align(
            alignment: AlignmentDirectional(0.0, 0.0),
            child: Container(
              width: 64.0,
              height: 64.0,
              decoration: BoxDecoration(
                color: valueOrDefault<Color>(
                  widget!.container1FillColor,
                  FlutterFlowTheme.of(context).iconColorDarkGray,
                ),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 38.0,
                    color: Color(0x80000000),
                    offset: Offset(
                      12.0,
                      12.0,
                    ),
                    spreadRadius: 3.0,
                  )
                ],
                shape: BoxShape.circle,
                border: Border.all(
                  color: valueOrDefault<Color>(
                    widget!.container1Border,
                    FlutterFlowTheme.of(context).secondaryBackground,
                  ),
                  width: 0.64,
                ),
              ),
            ),
          ),
          Align(
            alignment: AlignmentDirectional(0.0, 0.0),
            child: Container(
              width: 57.6,
              height: 57.6,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    blurRadius: 38.0,
                    color: Color(0x33000000),
                    offset: Offset(
                      12.0,
                      12.0,
                    ),
                    spreadRadius: 3.0,
                  )
                ],
                shape: BoxShape.circle,
                border: Border.all(
                  color: valueOrDefault<Color>(
                    widget!.container2Border,
                    Color(0xFF2A2C32),
                  ),
                  width: 3.0,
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
                    widget!.warningCircleColor,
                    FlutterFlowTheme.of(context).progressAvoid,
                  ),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: valueOrDefault<Color>(
                      widget!.warningCircleBorderColor,
                      FlutterFlowTheme.of(context).progressAvoid,
                    ),
                    width: 1.0,
                  ),
                ),
                child: Stack(
                  children: [
                    Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: widget!.popUpIcon!,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
