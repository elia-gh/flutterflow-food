import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/protocol/test_tile/test_tile_widget.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'package:expandable/expandable.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'test_dropdown_list_model.dart';
export 'test_dropdown_list_model.dart';

class TestDropdownListWidget extends StatefulWidget {
  const TestDropdownListWidget({
    super.key,
    this.description,
    this.label,
    this.expandedIcon,
    this.collapsedIcon,
    this.testActionList,
  });

  final String? description;
  final String? label;
  final Widget? expandedIcon;
  final Widget? collapsedIcon;
  final List<dynamic>? testActionList;

  @override
  State<TestDropdownListWidget> createState() => _TestDropdownListWidgetState();
}

class _TestDropdownListWidgetState extends State<TestDropdownListWidget> {
  late TestDropdownListModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TestDropdownListModel());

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
    return SingleChildScrollView(
      primary: false,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Stack(
            children: [
              Container(
                child: Container(
                  width: double.infinity,
                  color: Color(0x00000000),
                  child: ExpandableNotifier(
                    controller: _model.expandableExpandableController,
                    child: ExpandablePanel(
                      header: Container(),
                      collapsed: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Collapsed body text',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: Color(0x8A000000),
                                  letterSpacing: 0.0,
                                ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                      expanded: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 60.0, 0.0, 0.0),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.black,
                                FlutterFlowTheme.of(context).bGBlur2
                              ],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(0.0, -1.0),
                              end: AlignmentDirectional(0, 1.0),
                            ),
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(16.0),
                              bottomRight: Radius.circular(16.0),
                            ),
                            border: Border.all(
                              color: FlutterFlowTheme.of(context).strokeWhite,
                              width: 2.0,
                            ),
                          ),
                          child: Builder(
                            builder: (context) {
                              final testItemsRow =
                                  widget!.testActionList?.toList() ?? [];

                              return ListView.builder(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                scrollDirection: Axis.vertical,
                                itemCount: testItemsRow.length,
                                itemBuilder: (context, testItemsRowIndex) {
                                  final testItemsRowItem =
                                      testItemsRow[testItemsRowIndex];
                                  return Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 30.0, 16.0, 0.0),
                                    child: TestTileWidget(
                                      key: Key(
                                          'Key97u_${testItemsRowIndex}_of_${testItemsRow.length}'),
                                      checkboxInitialValue: true,
                                      checkBorderColor: Color(0x666F4E07),
                                      checkedColor: Color(0x666F4E07),
                                      textButtonLabel: 'Start >',
                                      subLabel: valueOrDefault<String>(
                                        getJsonField(
                                          testItemsRowItem,
                                          r'''$.testActionDescription''',
                                        )?.toString(),
                                        '3-session-per-week high-intensity interval training (HIIT) cycle can raise VO₂ max by ≈ 10 % in as little as six weeks.',
                                      ),
                                      showPillButton: true,
                                      showTextButton: true,
                                      label: valueOrDefault<String>(
                                        getJsonField(
                                          testItemsRowItem,
                                          r'''$.testActionTitle''',
                                        )?.toString(),
                                        'Smash Today’s HIIT Workout ',
                                      ),
                                      pillButtonLabel: valueOrDefault<String>(
                                        getJsonField(
                                          testItemsRowItem,
                                          r'''$.redirectionButtonName''',
                                        )?.toString(),
                                        'Purchase',
                                      ),
                                      onToggleOn: () async {},
                                      onToggleOff: () async {},
                                      onTapLink: () async {},
                                      onTapPill: () async {
                                        await actions.navigateScreenByKey(
                                          getJsonField(
                                            testItemsRowItem,
                                            r'''$.redirection''',
                                          ).toString(),
                                          <String, dynamic>{},
                                          <String, dynamic>{},
                                        );
                                      },
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ),
                      theme: ExpandableThemeData(
                        tapHeaderToExpand: true,
                        tapBodyToExpand: false,
                        tapBodyToCollapse: false,
                        headerAlignment: ExpandablePanelHeaderAlignment.center,
                        hasIcon: false,
                      ),
                    ),
                  ),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                    child: InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        _model.expandableExpandableController.toggle();
                        safeSetState(() {});
                      },
                      child: Container(
                        height: 80.7,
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
                              Expanded(
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      valueOrDefault<String>(
                                        widget!.label,
                                        'ACTIONS',
                                      ),
                                      textAlign: TextAlign.start,
                                      style: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .override(
                                            fontFamily: 'SF Pro Display',
                                            package:
                                                'whitelableapp_components_library_zjscap',
                                            fontSize: 10.0,
                                            letterSpacing: 2.0,
                                            fontWeight: FontWeight.w500,
                                            lineHeight: 1.4,
                                          ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    Text(
                                      valueOrDefault<String>(
                                        widget!.description,
                                        'What can I do to improve this score?',
                                      ),
                                      textAlign: TextAlign.start,
                                      style: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .override(
                                            font: GoogleFonts.montserrat(
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleLarge
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .textPrimary,
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleLarge
                                                    .fontStyle,
                                            lineHeight: 1.4,
                                          ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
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
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
