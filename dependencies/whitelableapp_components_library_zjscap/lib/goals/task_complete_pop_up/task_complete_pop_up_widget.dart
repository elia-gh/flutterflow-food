import '/buttons/button_v2/button_v2_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'task_complete_pop_up_model.dart';
export 'task_complete_pop_up_model.dart';

class TaskCompletePopUpWidget extends StatefulWidget {
  const TaskCompletePopUpWidget({
    super.key,
    this.button1Action,
    this.button2Action,
    this.alertIcon,
    this.label,
    this.sublabel,
    this.labelSize,
    this.sublabelSize,
    this.button1label,
    this.button2label,
    this.listString,
  });

  final Future Function()? button1Action;
  final Future Function()? button2Action;
  final Widget? alertIcon;
  final String? label;
  final String? sublabel;
  final double? labelSize;
  final double? sublabelSize;
  final String? button1label;
  final String? button2label;
  final List<String>? listString;

  @override
  State<TaskCompletePopUpWidget> createState() =>
      _TaskCompletePopUpWidgetState();
}

class _TaskCompletePopUpWidgetState extends State<TaskCompletePopUpWidget> {
  late TaskCompletePopUpModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TaskCompletePopUpModel());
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
      height: double.infinity,
      decoration: BoxDecoration(),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(0.0),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 5.0,
            sigmaY: 5.0,
          ),
          child: InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () async {
              Navigator.pop(context);
            },
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).bGPopupGradientTop,
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 4.0,
                          color: Color(0x27000000),
                          offset: Offset(
                            0.0,
                            4.0,
                          ),
                        )
                      ],
                      borderRadius: BorderRadius.circular(24.0),
                    ),
                    child: Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          16.0, 24.0, 16.0, 24.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          if (widget!.alertIcon != null)
                            Container(
                              width: 64.0,
                              height: 64.0,
                              decoration: BoxDecoration(
                                color: Theme.of(context).brightness ==
                                        Brightness.light
                                    ? Colors.white
                                    : Color(0x1AFFFFFF),
                                boxShadow: [
                                  BoxShadow(
                                    blurRadius: 4.0,
                                    color: Color(0x1A000000),
                                    offset: Offset(
                                      2.0,
                                      4.0,
                                    ),
                                  )
                                ],
                                shape: BoxShape.circle,
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(4.0),
                                child: Container(
                                  width: double.infinity,
                                  height: double.infinity,
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? Colors.white
                                        : Color(0x1AFFFFFF),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: FlutterFlowTheme.of(context)
                                          .iconButtonOutline,
                                      width: 2.0,
                                    ),
                                  ),
                                  child: widget!.alertIcon!,
                                ),
                              ),
                            ),
                          if (widget!.label != null && widget!.label != '')
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 24.0, 0.0, 0.0),
                              child: Text(
                                valueOrDefault<String>(
                                  widget!.label,
                                  'Move Daily',
                                ),
                                textAlign: TextAlign.center,
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      fontSize: valueOrDefault<double>(
                                        widget!.labelSize,
                                        16.0,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                            ),
                          if (widget!.sublabel != null &&
                              widget!.sublabel != '')
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 8.0, 0.0, 0.0),
                              child: Text(
                                valueOrDefault<String>(
                                  widget!.sublabel,
                                  'To achieve this Milestone:',
                                ),
                                textAlign: TextAlign.center,
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context)
                                          .textSecondary,
                                      fontSize: valueOrDefault<double>(
                                        widget!.sublabelSize,
                                        14.0,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                            ),
                          if (widget!.listString!.length >= 1)
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 16.0, 0.0, 0.0),
                              child: Builder(
                                builder: (context) {
                                  final data = widget!.listString
                                          ?.map((e) => e)
                                          .toList()
                                          ?.toList() ??
                                      [];

                                  return Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children:
                                        List.generate(data.length, (dataIndex) {
                                      final dataItem = data[dataIndex];
                                      return Row(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 3.0, 0.0, 0.0),
                                            child: Container(
                                              width: 8.0,
                                              height: 8.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .gray300,
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              dataItem,
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        package:
                                                            'whitelableapp_components_library_zjscap',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .textSecondary,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                      ),
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 4.0)),
                                      );
                                    }).divide(SizedBox(height: 8.0)),
                                  );
                                },
                              ),
                            ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 32.0, 0.0, 0.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                if (widget!.button1label != null &&
                                    widget!.button1label != '')
                                  Expanded(
                                    child: wrapWithModel(
                                      model: _model.buttonV2Model1,
                                      updateCallback: () => safeSetState(() {}),
                                      child: ButtonV2Widget(
                                        borderColor:
                                            FlutterFlowTheme.of(context)
                                                .iconButtonOutline,
                                        buttonColor:
                                            FlutterFlowTheme.of(context)
                                                .iconButtonBG,
                                        buttonLabel: widget!.button1label,
                                        labelColor: FlutterFlowTheme.of(context)
                                            .textPrimary,
                                        labelFontSize: 16.0,
                                        buttonGradient1:
                                            FlutterFlowTheme.of(context)
                                                .buttonSecondaryDefault,
                                        buttonGradient2:
                                            FlutterFlowTheme.of(context)
                                                .buttonSecondaryDefault,
                                        onTapAction: () async {
                                          Navigator.pop(context, 'action1');
                                        },
                                      ),
                                    ),
                                  ),
                                if (widget!.button2label != null &&
                                    widget!.button2label != '')
                                  Expanded(
                                    child: wrapWithModel(
                                      model: _model.buttonV2Model2,
                                      updateCallback: () => safeSetState(() {}),
                                      child: ButtonV2Widget(
                                        borderColor:
                                            FlutterFlowTheme.of(context)
                                                .gray300,
                                        buttonLabel: widget!.button2label,
                                        labelColor: FlutterFlowTheme.of(context)
                                            .textPrimary,
                                        buttonGradient1:
                                            FlutterFlowTheme.of(context)
                                                .buttonPrimary1,
                                        buttonGradient2:
                                            FlutterFlowTheme.of(context)
                                                .buttonPrimary2,
                                        onTapAction: () async {
                                          Navigator.pop(context, 'action2');
                                        },
                                      ),
                                    ),
                                  ),
                              ].divide(SizedBox(width: 8.0)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
