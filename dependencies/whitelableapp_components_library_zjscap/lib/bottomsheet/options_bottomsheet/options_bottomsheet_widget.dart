import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'options_bottomsheet_model.dart';
export 'options_bottomsheet_model.dart';

class OptionsBottomsheetWidget extends StatefulWidget {
  const OptionsBottomsheetWidget({
    super.key,
    bool? showDragIcon,
    this.containerRadius,
    this.containerInnerPadding,
    this.option1,
    this.option2,
    this.label,
    this.subtext,
    this.labelFontSize,
    this.subtextFontSize,
    this.labelColor,
    this.subtextColor,
    this.option1OnTapAction,
    this.option2OnTapAction,
    this.option3,
    this.option4,
    this.option3OnTapAction,
    this.option4OnTapAction,
  }) : this.showDragIcon = showDragIcon ?? true;

  final bool showDragIcon;
  final double? containerRadius;
  final double? containerInnerPadding;
  final Widget Function()? option1;
  final Widget Function()? option2;
  final String? label;
  final String? subtext;
  final double? labelFontSize;
  final double? subtextFontSize;
  final Color? labelColor;
  final Color? subtextColor;
  final Future Function()? option1OnTapAction;
  final Future Function()? option2OnTapAction;
  final Widget Function()? option3;
  final Widget Function()? option4;
  final Future Function()? option3OnTapAction;
  final Future Function()? option4OnTapAction;

  @override
  State<OptionsBottomsheetWidget> createState() =>
      _OptionsBottomsheetWidgetState();
}

class _OptionsBottomsheetWidgetState extends State<OptionsBottomsheetWidget> {
  late OptionsBottomsheetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OptionsBottomsheetModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget!.showDragIcon)
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 8.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 64.0,
                  height: 4.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).bGPopupGradientTop,
                    borderRadius: BorderRadius.circular(50.0),
                  ),
                ),
              ],
            ),
          ),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                FlutterFlowTheme.of(context).bGPopupGradientTop,
                FlutterFlowTheme.of(context).bGPopupGradientBottom
              ],
              stops: [0.0, 1.0],
              begin: AlignmentDirectional(0.0, -1.0),
              end: AlignmentDirectional(0, 1.0),
            ),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(valueOrDefault<double>(
                widget!.containerRadius,
                16.0,
              )),
              topRight: Radius.circular(valueOrDefault<double>(
                widget!.containerRadius,
                16.0,
              )),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(valueOrDefault<double>(
              widget!.containerInnerPadding,
              16.0,
            )),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (widget!.label != null && widget!.label != '')
                  Text(
                    valueOrDefault<String>(
                      widget!.label,
                      'Select Cardio',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: valueOrDefault<Color>(
                            widget!.labelColor,
                            FlutterFlowTheme.of(context).textPrimary,
                          ),
                          fontSize: valueOrDefault<double>(
                            widget!.labelFontSize,
                            20.0,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                if (widget!.subtext != null && widget!.subtext != '')
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 6.0, 0.0, 0.0),
                    child: Text(
                      valueOrDefault<String>(
                        widget!.subtext,
                        'Please select from preferred cardio wanted to do',
                      ),
                      textAlign: TextAlign.start,
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: valueOrDefault<Color>(
                              widget!.subtextColor,
                              FlutterFlowTheme.of(context).textSecondary,
                            ),
                            fontSize: valueOrDefault<double>(
                              widget!.subtextFontSize,
                              14.0,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.normal,
                          ),
                    ),
                  ),
                Align(
                  alignment: AlignmentDirectional(-1.0, 0.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 32.0, 0.0, 40.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (widget!.option1 != null)
                          InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              await widget.option1OnTapAction?.call();
                            },
                            child: Builder(builder: (_) {
                              return widget.option1 != null
                                  ? widget.option1!()
                                  : SizedBox.shrink();
                            }),
                          ),
                        if (widget!.option2 != null)
                          Divider(
                            thickness: 1.0,
                            color: FlutterFlowTheme.of(context).strokeSecondary,
                          ),
                        if (widget!.option2 != null)
                          InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              await widget.option2OnTapAction?.call();
                            },
                            child: Builder(builder: (_) {
                              return widget.option2 != null
                                  ? widget.option2!()
                                  : SizedBox.shrink();
                            }),
                          ),
                        if (widget!.option3 != null)
                          Divider(
                            thickness: 1.0,
                            color: FlutterFlowTheme.of(context).strokeSecondary,
                          ),
                        if (widget!.option3 != null)
                          InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              await widget.option3OnTapAction?.call();
                            },
                            child: Builder(builder: (_) {
                              return widget.option3 != null
                                  ? widget.option3!()
                                  : SizedBox.shrink();
                            }),
                          ),
                        if (widget!.option4 != null)
                          Divider(
                            thickness: 1.0,
                            color: FlutterFlowTheme.of(context).strokeSecondary,
                          ),
                        if (widget!.option4 != null)
                          InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              await widget.option4OnTapAction?.call();
                            },
                            child: Builder(builder: (_) {
                              return widget.option4 != null
                                  ? widget.option4!()
                                  : SizedBox.shrink();
                            }),
                          ),
                      ].divide(SizedBox(height: 12.0)),
                    ),
                  ),
                ),
              ].addToEnd(SizedBox(height: 24.0)),
            ),
          ),
        ),
      ],
    );
  }
}
