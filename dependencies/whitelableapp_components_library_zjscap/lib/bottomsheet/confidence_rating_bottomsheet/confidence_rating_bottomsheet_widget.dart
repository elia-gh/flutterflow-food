import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/list_items/list_arrow_icon_test/list_arrow_icon_test_widget.dart';
import '/progress_bar/progress_bar_confidence_rating/progress_bar_confidence_rating_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'confidence_rating_bottomsheet_model.dart';
export 'confidence_rating_bottomsheet_model.dart';

class ConfidenceRatingBottomsheetWidget extends StatefulWidget {
  const ConfidenceRatingBottomsheetWidget({
    super.key,
    this.label,
    this.subLabel,
  });

  final String? label;
  final String? subLabel;

  @override
  State<ConfidenceRatingBottomsheetWidget> createState() =>
      _ConfidenceRatingBottomsheetWidgetState();
}

class _ConfidenceRatingBottomsheetWidgetState
    extends State<ConfidenceRatingBottomsheetWidget> {
  late ConfidenceRatingBottomsheetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ConfidenceRatingBottomsheetModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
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
                  gradient: LinearGradient(
                    colors: [
                      FlutterFlowTheme.of(context).bGPopupGradientTop,
                      FlutterFlowTheme.of(context).bGPopupGradientBottom
                    ],
                    stops: [0.0, 1.0],
                    begin: AlignmentDirectional(0.0, -1.0),
                    end: AlignmentDirectional(0, 1.0),
                  ),
                  borderRadius: BorderRadius.circular(50.0),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Container(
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
                topLeft: Radius.circular(16.0),
                topRight: Radius.circular(16.0),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 16.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          valueOrDefault<String>(
                            widget!.label,
                            'Confidence Rating',
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    fontSize: 20.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                  ),
                        ),
                      ],
                    ),
                  ),
                  wrapWithModel(
                    model: _model.progressBarConfidenceRatingModel,
                    updateCallback: () => safeSetState(() {}),
                    child: ProgressBarConfidenceRatingWidget(
                      progress: 10.0,
                      lowLabel: 'Low',
                      moderateLabel: 'Moderate',
                      highLabel: 'High',
                      lowIcon: FaIcon(
                        FontAwesomeIcons.arrowDown,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 5.0,
                      ),
                      moderateIcon: FaIcon(
                        FontAwesomeIcons.arrowRight,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 5.0,
                      ),
                      highIcon: FaIcon(
                        FontAwesomeIcons.arrowUp,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 5.0,
                      ),
                      description:
                          'We have miniminal description here usually if it\'s low, moderate or high only.',
                      descriptionColor:
                          FlutterFlowTheme.of(context).iconSecondary,
                      value: widget!.label,
                    ),
                  ),
                  SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Opacity(
                              opacity: 0.6,
                              child: Text(
                                valueOrDefault<String>(
                                  widget!.subLabel,
                                  'IMPROVE YOUR RATING',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .override(
                                      font: GoogleFonts.montserrat(
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.02,
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                      lineHeight: 1.4,
                                    ),
                              ),
                            ),
                          ],
                        ),
                        Builder(
                          builder: (context) {
                            final testRatingItemsRow =
                                FFAppState().testRatingItems.toList();

                            return ListView.builder(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              itemCount: testRatingItemsRow.length,
                              itemBuilder: (context, testRatingItemsRowIndex) {
                                final testRatingItemsRowItem =
                                    testRatingItemsRow[testRatingItemsRowIndex];
                                return Container(
                                  width: double.infinity,
                                  child: wrapWithModel(
                                    model:
                                        _model.listArrowIconTestModels.getModel(
                                      getJsonField(
                                        testRatingItemsRowItem,
                                        r'''$.id''',
                                      ).toString(),
                                      testRatingItemsRowIndex,
                                    ),
                                    updateCallback: () => safeSetState(() {}),
                                    child: ListArrowIconTestWidget(
                                      key: Key(
                                        'Keyw4t_${getJsonField(
                                          testRatingItemsRowItem,
                                          r'''$.id''',
                                        ).toString()}',
                                      ),
                                      label: getJsonField(
                                        testRatingItemsRowItem,
                                        r'''$.label''',
                                      ).toString(),
                                      icon: Icon(
                                        Icons.check_rounded,
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        size: 12.0,
                                      ),
                                      hasIcon: false,
                                      hasSubtext: true,
                                      subLabel: getJsonField(
                                        testRatingItemsRowItem,
                                        r'''$.subLabel''',
                                      ).toString(),
                                      subLabelSize: 10.0,
                                      subLabelColor:
                                          FlutterFlowTheme.of(context)
                                              .secondaryText,
                                      labelSize: 14.0,
                                      labelColor: FlutterFlowTheme.of(context)
                                          .textPrimary,
                                      checkboxSize: 20.0,
                                      onTap: () async {},
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ].divide(SizedBox(height: 12.0)),
                    ),
                  ),
                ].divide(SizedBox(height: 16.0)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
