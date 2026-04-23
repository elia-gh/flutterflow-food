import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'calendar_header_model.dart';
export 'calendar_header_model.dart';

class CalendarHeaderWidget extends StatefulWidget {
  const CalendarHeaderWidget({
    super.key,
    this.text,
    this.textFontSize,
    this.textFontColor,
    this.leftButtonSize,
    this.leftButtonIcon,
    this.rightButtonSize,
    this.rightButtonIcon,
  });

  final String? text;
  final double? textFontSize;
  final Color? textFontColor;
  final double? leftButtonSize;
  final Widget? leftButtonIcon;
  final double? rightButtonSize;
  final Widget? rightButtonIcon;

  @override
  State<CalendarHeaderWidget> createState() => _CalendarHeaderWidgetState();
}

class _CalendarHeaderWidgetState extends State<CalendarHeaderWidget> {
  late CalendarHeaderModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CalendarHeaderModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              FlutterFlowIconButton(
                buttonSize: widget!.leftButtonSize,
                fillColor: Colors.transparent,
                icon: widget!.leftButtonIcon!,
                onPressed: () {
                  print('IconButton pressed ...');
                },
              ),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                  ),
                  child: Align(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: Text(
                      valueOrDefault<String>(
                        widget!.text,
                        'date',
                      ),
                      textAlign: TextAlign.center,
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: widget!.textFontColor,
                            fontSize: widget!.textFontSize,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.normal,
                          ),
                    ),
                  ),
                ),
              ),
              FlutterFlowIconButton(
                buttonSize: widget!.rightButtonSize,
                fillColor: Colors.transparent,
                icon: widget!.rightButtonIcon!,
                onPressed: () {
                  print('IconButton pressed ...');
                },
              ),
            ].divide(SizedBox(width: 4.0)),
          ),
        ],
      ),
    );
  }
}
