import '/cards/test_example_result/test_example_result_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:expandable/expandable.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'test_result_list_model.dart';
export 'test_result_list_model.dart';

class TestResultListWidget extends StatefulWidget {
  const TestResultListWidget({
    super.key,
    this.label,
    this.reportSublabel,
    this.thumbnailURL,
    this.reportLeadingIcon,
    this.reportLabelColor,
    this.reportSubLabelColor,
    this.exampleResultList,
    required this.isAIBubbleWoman,
    this.onRecordTap,
    this.descriptions,
  });

  final String? label;
  final String? reportSublabel;
  final String? thumbnailURL;
  final Widget? reportLeadingIcon;
  final Color? reportLabelColor;
  final Color? reportSubLabelColor;
  final List<dynamic>? exampleResultList;
  final bool? isAIBubbleWoman;
  final Future Function(String title, String description, String webURL)?
      onRecordTap;
  final String? descriptions;

  @override
  State<TestResultListWidget> createState() => _TestResultListWidgetState();
}

class _TestResultListWidgetState extends State<TestResultListWidget> {
  late TestResultListModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TestResultListModel());

    _model.expandableExpandableController =
        ExpandableController(initialExpanded: true)
          ..addListener(() => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Stack(
          children: [
            Container(
              decoration: BoxDecoration(),
              child: ExpandableNotifier(
                controller: _model.expandableExpandableController,
                child: ExpandablePanel(
                  header: Container(),
                  collapsed: Container(),
                  expanded: Container(
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 11.9,
                          color: Color(0x08000000),
                          offset: Offset(
                            0.0,
                            4.0,
                          ),
                          spreadRadius: 0.0,
                        )
                      ],
                      gradient: LinearGradient(
                        colors: [
                          FlutterFlowTheme.of(context).grayBlack,
                          Color(0xFF231A16)
                        ],
                        stops: [0.0, 1.0],
                        begin: AlignmentDirectional(-1.0, -0.87),
                        end: AlignmentDirectional(1.0, 0.87),
                      ),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(16.0),
                        bottomRight: Radius.circular(16.0),
                      ),
                      border: Border.all(
                        color: FlutterFlowTheme.of(context).strokePrimary,
                        width: 2.0,
                      ),
                    ),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 20.0),
                      child: Builder(
                        builder: (context) {
                          final exampleResultListData =
                              widget!.exampleResultList?.toList() ?? [];

                          return Column(
                            mainAxisSize: MainAxisSize.max,
                            children:
                                List.generate(exampleResultListData.length,
                                    (exampleResultListDataIndex) {
                              final exampleResultListDataItem =
                                  exampleResultListData[
                                      exampleResultListDataIndex];
                              return Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 20.0, 16.0, 0.0),
                                      child: TestExampleResultWidget(
                                        key: Key(
                                            'Key8ar_${exampleResultListDataIndex}_of_${exampleResultListData.length}'),
                                        label: valueOrDefault<String>(
                                          getJsonField(
                                            exampleResultListDataItem,
                                            r'''$.metricName''',
                                          )?.toString(),
                                          'CPET RESULT',
                                        ),
                                        labelcolor: valueOrDefault<Color>(
                                          widget!.reportLabelColor,
                                          FlutterFlowTheme.of(context)
                                              .primaryText,
                                        ),
                                        hideLabel: false,
                                        imageURL: widget!.thumbnailURL,
                                        icon: widget!.reportLeadingIcon,
                                        subLabel: getJsonField(
                                          exampleResultListDataItem,
                                          r'''$.metricDescription''',
                                        ).toString(),
                                        subLabelColor: valueOrDefault<Color>(
                                          widget!.reportSubLabelColor,
                                          FlutterFlowTheme.of(context)
                                              .secondaryText,
                                        ),
                                        onTap: () async {
                                          await widget.onRecordTap?.call(
                                            'CPET TEST RESULT',
                                            'Example Test Result',
                                            getJsonField(
                                              exampleResultListDataItem,
                                              r'''$.exampleResultPdfLink''',
                                            ).toString(),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }),
                          );
                        },
                      ),
                    ),
                  ),
                  theme: ExpandableThemeData(
                    tapHeaderToExpand: true,
                    tapBodyToExpand: true,
                    tapBodyToCollapse: true,
                    headerAlignment: ExpandablePanelHeaderAlignment.center,
                    hasIcon: false,
                  ),
                ),
              ),
            ),
            Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    _model.expandableExpandableController.toggle();
                    safeSetState(() {});
                  },
                  child: Container(
                    height: 60.0,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          FlutterFlowTheme.of(context).bGCardPrimary1,
                          FlutterFlowTheme.of(context).bGCardPrimary2
                        ],
                        stops: [0.0, 1.0],
                        begin: AlignmentDirectional(-1.0, 0.0),
                        end: AlignmentDirectional(1.0, 0),
                      ),
                      borderRadius: BorderRadius.circular(16.0),
                      border: Border.all(
                        color: FlutterFlowTheme.of(context).strokePrimary,
                        width: 2.0,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                valueOrDefault<String>(
                                  widget!.descriptions,
                                  'Example Results',
                                ),
                                textAlign: TextAlign.start,
                                style: FlutterFlowTheme.of(context)
                                    .titleLarge
                                    .override(
                                      font: GoogleFonts.montserrat(
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleLarge
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .textPrimary,
                                      fontSize: 16.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .fontStyle,
                                      lineHeight: 1.4,
                                    ),
                              ),
                            ],
                          ),
                          Stack(
                            children: [
                              if (_model.expandableExpandableController
                                      .expanded ??
                                  true)
                                Icon(
                                  Icons.keyboard_arrow_up,
                                  color: FlutterFlowTheme.of(context)
                                      .iconSecondary,
                                  size: 24.0,
                                ),
                              if (!_model
                                  .expandableExpandableController.expanded!)
                                Icon(
                                  Icons.keyboard_arrow_down,
                                  color: FlutterFlowTheme.of(context)
                                      .iconSecondary,
                                  size: 24.0,
                                ),
                            ],
                          ),
                        ].divide(SizedBox(width: 16.0)),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
