import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/levers/accordion_action_item/accordion_action_item_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'actions_accordion_model.dart';
export 'actions_accordion_model.dart';

class ActionsAccordionWidget extends StatefulWidget {
  const ActionsAccordionWidget({
    super.key,
    this.leverActions,
  });

  final List<dynamic>? leverActions;

  @override
  State<ActionsAccordionWidget> createState() => _ActionsAccordionWidgetState();
}

class _ActionsAccordionWidgetState extends State<ActionsAccordionWidget> {
  late ActionsAccordionModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ActionsAccordionModel());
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
        gradient: LinearGradient(
          colors: [Color(0xFF231A16), Colors.transparent],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
          bottomLeft: Radius.circular(16.0),
          bottomRight: Radius.circular(16.0),
        ),
        border: Border.all(
          color: Color(0x07FFFFFF),
          width: 2.0,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () async {
              _model.isOpen = !_model.isOpen;
              safeSetState(() {});
            },
            child: Container(
              width: double.infinity,
              height: 100.0,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF3F2B27), Color(0xFF282522)],
                  stops: [0.0, 1.0],
                  begin: AlignmentDirectional(-1.0, 0.0),
                  end: AlignmentDirectional(1.0, 0),
                ),
                borderRadius: BorderRadius.circular(16.0),
                border: Border.all(
                  color: Color(0x07FFFFFF),
                  width: 2.0,
                ),
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 18.0, 16.0, 16.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Opacity(
                            opacity: 0.6,
                            child: Text(
                              'ACTIONS',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.montserrat(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Colors.white,
                                    fontSize: 10.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          ),
                          Container(
                            width: 170.0,
                            decoration: BoxDecoration(),
                            child: Text(
                              'What can I do to improve this score?',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.montserrat(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Colors.white,
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          ),
                        ].divide(SizedBox(height: 8.0)),
                      ),
                    ),
                    Builder(
                      builder: (context) {
                        if (_model.isOpen) {
                          return Opacity(
                            opacity: 0.4,
                            child: Icon(
                              FFIcons.kcaretUp,
                              color: Colors.white,
                              size: 16.0,
                            ),
                          );
                        } else {
                          return Opacity(
                            opacity: 0.4,
                            child: Icon(
                              FFIcons.kcaretDown,
                              color: Colors.white,
                              size: 16.0,
                            ),
                          );
                        }
                      },
                    ),
                  ].divide(SizedBox(width: 10.0)),
                ),
              ),
            ),
          ),
          if (_model.isOpen)
            Container(
              width: double.infinity,
              decoration: BoxDecoration(),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                child: Builder(
                  builder: (context) {
                    final leverAction = widget!.leverActions
                            ?.map((e) => e)
                            .toList()
                            ?.toList() ??
                        [];

                    return ListView.separated(
                      padding: EdgeInsets.fromLTRB(
                        0,
                        16.0,
                        0,
                        16.0,
                      ),
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      itemCount: leverAction.length,
                      separatorBuilder: (_, __) => SizedBox(height: 8.0),
                      itemBuilder: (context, leverActionIndex) {
                        final leverActionItem = leverAction[leverActionIndex];
                        return Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            wrapWithModel(
                              model: _model.accordionActionItemModels.getModel(
                                getJsonField(
                                  leverActionItem,
                                  r'''$.leverActionId''',
                                ).toString(),
                                leverActionIndex,
                              ),
                              updateCallback: () => safeSetState(() {}),
                              child: AccordionActionItemWidget(
                                key: Key(
                                  'Key34f_${getJsonField(
                                    leverActionItem,
                                    r'''$.leverActionId''',
                                  ).toString()}',
                                ),
                                label: getJsonField(
                                  leverActionItem,
                                  r'''$.leverActionTitle''',
                                ).toString(),
                                description: getJsonField(
                                  leverActionItem,
                                  r'''$.leverActionDescription''',
                                ).toString(),
                                isTextButton: getJsonField(
                                  leverActionItem,
                                  r'''$.isTextButton''',
                                ),
                                buttonText: getJsonField(
                                  leverActionItem,
                                  r'''$.leverButtonRedirectionName''',
                                ).toString(),
                              ),
                            ),
                            Container(
                              width: double.infinity,
                              height: 1.0,
                              decoration: BoxDecoration(
                                color: Color(0x19000000),
                                borderRadius: BorderRadius.circular(0.0),
                              ),
                            ),
                          ].divide(SizedBox(height: 3.0)),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}
