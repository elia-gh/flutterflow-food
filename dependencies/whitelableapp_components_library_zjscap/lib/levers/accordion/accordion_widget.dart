import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/levers/accordion_action_item/accordion_action_item_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'accordion_model.dart';
export 'accordion_model.dart';

class AccordionWidget extends StatefulWidget {
  const AccordionWidget({
    super.key,
    this.actions,
  });

  final dynamic actions;

  @override
  State<AccordionWidget> createState() => _AccordionWidgetState();
}

class _AccordionWidgetState extends State<AccordionWidget> {
  late AccordionModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AccordionModel());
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
      child: Stack(
        children: [
          if (_model.isOpen)
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 70.0, 0.0, 0.0),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF231A16), Colors.transparent],
                    stops: [0.0, 1.0],
                    begin: AlignmentDirectional(-1.0, 0.0),
                    end: AlignmentDirectional(1.0, 0),
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(16.0),
                    bottomRight: Radius.circular(16.0),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      wrapWithModel(
                        model: _model.accordionActionItemModel1,
                        updateCallback: () => safeSetState(() {}),
                        child: AccordionActionItemWidget(
                          label: 'Complete Today\'s HIIT Workout',
                          description:
                              '3 × 20 min HIIT/week can provide a significant boost to telomere length compared with steady-state cardio.',
                          isTextButton: true,
                          buttonText: 'Start',
                        ),
                      ),
                      wrapWithModel(
                        model: _model.accordionActionItemModel2,
                        updateCallback: () => safeSetState(() {}),
                        child: AccordionActionItemWidget(
                          label: 'Use “Telomere Guard” Supplement Pack',
                          description:
                              'Daily omega-3 EPA/DHA plus vitamin D₃ + K₂ has been shown to slow.',
                          isTextButton: false,
                          buttonText: 'Purchase',
                        ),
                      ),
                      wrapWithModel(
                        model: _model.accordionActionItemModel3,
                        updateCallback: () => safeSetState(() {}),
                        child: AccordionActionItemWidget(
                          label: 'Equip a Smart Mindfulness Headset',
                          description:
                              'Enjoy guided sessions that “do the work for you” without having to.',
                          isTextButton: false,
                          buttonText: 'Browse',
                        ),
                      ),
                      wrapWithModel(
                        model: _model.accordionActionItemModel4,
                        updateCallback: () => safeSetState(() {}),
                        child: AccordionActionItemWidget(
                          label: '10 Minutes of Mindfulness',
                          description:
                              'Uploading a fresh Flow-FISH/qPCR result (e.g., TeloYears kit) gives.',
                          isTextButton: false,
                          buttonText: 'Order Now',
                        ),
                      ),
                      wrapWithModel(
                        model: _model.accordionActionItemModel5,
                        updateCallback: () => safeSetState(() {}),
                        child: AccordionActionItemWidget(
                          label: '10 Minutes of Mindfulness',
                          description:
                              'Mindfulness-based practices raise telomerase activity and slow telomere attrition in meta-analyses.',
                          isTextButton: false,
                          buttonText: 'Order Now',
                        ),
                      ),
                    ]
                        .divide(SizedBox(height: 8.0))
                        .addToStart(SizedBox(height: 45.0))
                        .addToEnd(SizedBox(height: 16.0)),
                  ),
                ),
              ),
            ),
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
                  color: Color(0x08FFFFFF),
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
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    letterSpacing: 0.0,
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
        ],
      ),
    );
  }
}
