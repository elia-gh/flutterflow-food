import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'square_icon_model.dart';
export 'square_icon_model.dart';

class SquareIconWidget extends StatefulWidget {
  const SquareIconWidget({
    super.key,
    this.borderColor,
    this.innerPadding,
    this.buttonColor,
    this.buttonIcon,
    this.onTapAction,
    double? buttonHeight,
    double? buttonWidth,
  })  : this.buttonHeight = buttonHeight ?? 40.0,
        this.buttonWidth = buttonWidth ?? 40.0;

  final Color? borderColor;
  final double? innerPadding;
  final Color? buttonColor;
  final Widget? buttonIcon;
  final Future Function()? onTapAction;
  final double buttonHeight;
  final double buttonWidth;

  @override
  State<SquareIconWidget> createState() => _SquareIconWidgetState();
}

class _SquareIconWidgetState extends State<SquareIconWidget> {
  late SquareIconModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SquareIconModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 40.0,
          height: 40.0,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                blurRadius: 2.0,
                color: Color(0x4DFFFFFF),
                offset: Offset(1.0, 0.0),
              )
            ],
            borderRadius: BorderRadius.circular(11.0),
            border: Border.all(
              color: valueOrDefault<Color>(
                widget!.borderColor,
                FlutterFlowTheme.of(context).strokeSecondary,
              ),
            ),
          ),
          child: Stack(
            children: [
              Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Padding(
                  padding: EdgeInsets.all(valueOrDefault<double>(
                    widget!.innerPadding,
                    5.0,
                  )),
                  child: Container(
                    width: 30.0,
                    height: 30.0,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 16.0,
                          color: Color(0x67FFFFFF),
                          offset: Offset(
                            -10.0,
                            -10.0,
                          ),
                        )
                      ],
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    alignment: AlignmentDirectional(0.0, 0.0),
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Padding(
                  padding: EdgeInsets.all(valueOrDefault<double>(
                    widget!.innerPadding,
                    5.0,
                  )),
                  child: Container(
                    width: 30.0,
                    height: 30.0,
                    decoration: BoxDecoration(
                      color: valueOrDefault<Color>(
                        widget!.buttonColor,
                        FlutterFlowTheme.of(context).secondaryBackground,
                      ),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 4.0,
                          color: Color(0xFFB5C3CC),
                          offset: Offset(
                            2.0,
                            2.0,
                          ),
                        )
                      ],
                      borderRadius: BorderRadius.circular(8.0),
                      border: Border.all(
                        color: Color(0xCCFFFFFF),
                      ),
                    ),
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: Stack(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      children: [
                        FaIcon(
                          FontAwesomeIcons.clock,
                          color: FlutterFlowTheme.of(context).iconSecondary,
                          size: 13.0,
                        ),
                      ],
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
