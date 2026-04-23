import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/questions_and_responses/checkbox/checkbox_widget.dart';
import 'dart:ui';
import '/flutter_flow/random_data_util.dart' as random_data;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'questions_and_response_test_page_model.dart';
export 'questions_and_response_test_page_model.dart';

class QuestionsAndResponseTestPageWidget extends StatefulWidget {
  const QuestionsAndResponseTestPageWidget({super.key});

  static String routeName = 'QuestionsAndResponseTestPage';
  static String routePath = '/questionsAndResponseTestPage';
  static void maybeSetRouteName(String? updatedRouteName) =>
      routeName = updatedRouteName ?? routeName;
  static void maybeSetRoutePath(String? updatedRoutePath) =>
      routePath = updatedRoutePath ?? routePath;

  @override
  State<QuestionsAndResponseTestPageWidget> createState() =>
      _QuestionsAndResponseTestPageWidgetState();
}

class _QuestionsAndResponseTestPageWidgetState
    extends State<QuestionsAndResponseTestPageWidget> {
  late QuestionsAndResponseTestPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => QuestionsAndResponseTestPageModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          automaticallyImplyLeading: true,
          title: Text(
            'Questions & Responses',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  fontFamily: 'SF Pro Display',
                  package: 'whitelableapp_components_library_zjscap',
                  color: Colors.white,
                  fontSize: 22.0,
                  letterSpacing: 0.0,
                ),
          ),
          actions: [],
          centerTitle: false,
          elevation: 2.0,
        ),
        body: SafeArea(
          top: true,
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Radio button variations',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            fontSize: 16.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
                      child: wrapWithModel(
                        model: _model.checkboxModel1,
                        updateCallback: () => safeSetState(() {}),
                        child: CheckboxWidget(
                          containerBorderColor: Colors.transparent,
                          containerRadius: 0.0,
                          innerPadding: 0.0,
                          checkboxColor:
                              FlutterFlowTheme.of(context).colorsBlue,
                          checkboxSize: 28.0,
                          checkboxLabel: 'CHECKED ITEM',
                          labelSize: 16.0,
                          showLinkButton: false,
                          isRadioButton: true,
                          itemValue: '1',
                          selectionGroup: _model.group2,
                          checkboxAlignment: CheckboxAlignment.mid,
                          onTapAction: () async {
                            _model.group2 = [];
                            _model.addToGroup2('1');
                            safeSetState(() {});
                          },
                          onLinkBtnTapAction: () async {},
                        ),
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 12.0, 0.0, 0.0),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                _model.group2 = [];
                                _model.addToGroup2('1');
                                safeSetState(() {});
                              },
                              child: wrapWithModel(
                                model: _model.checkboxModel2,
                                updateCallback: () => safeSetState(() {}),
                                child: CheckboxWidget(
                                  containerBorderColor: Colors.transparent,
                                  containerRadius: 0.0,
                                  innerPadding: 0.0,
                                  checkboxColor:
                                      FlutterFlowTheme.of(context).colorsBlue,
                                  checkboxSize: 28.0,
                                  checkboxLabel: 'CHECKED ITEM',
                                  labelSize: 16.0,
                                  showLinkButton: false,
                                  isRadioButton: true,
                                  itemValue: '2',
                                  selectionGroup: _model.group2,
                                  checkboxAlignment: CheckboxAlignment.mid,
                                  onTapAction: () async {
                                    _model.group2 = [];
                                    _model.addToGroup2('2');
                                    safeSetState(() {});
                                  },
                                  onLinkBtnTapAction: () async {},
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 12.0, 0.0, 0.0),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                _model.group2 = [];
                                _model.addToGroup2('1');
                                safeSetState(() {});
                              },
                              child: wrapWithModel(
                                model: _model.checkboxModel3,
                                updateCallback: () => safeSetState(() {}),
                                child: CheckboxWidget(
                                  containerBorderColor: Colors.transparent,
                                  containerRadius: 0.0,
                                  innerPadding: 0.0,
                                  checkboxColor:
                                      FlutterFlowTheme.of(context).colorsBlue,
                                  checkboxSize: 28.0,
                                  checkboxLabel: 'Checked Item',
                                  labelSize: 16.0,
                                  showLinkButton: false,
                                  isRadioButton: true,
                                  itemValue: '3',
                                  selectionGroup: _model.group2,
                                  checkboxAlignment: CheckboxAlignment.mid,
                                  onTapAction: () async {
                                    _model.group2 = [];
                                    _model.addToGroup2('3');
                                    safeSetState(() {});
                                  },
                                  onLinkBtnTapAction: () async {},
                                ),
                              ),
                            ),
                          ),
                        ),
                      ].divide(SizedBox(width: 12.0)),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
                      child: InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          _model.group2 = [];
                          _model.addToGroup2('1');
                          safeSetState(() {});
                        },
                        child: wrapWithModel(
                          model: _model.checkboxModel4,
                          updateCallback: () => safeSetState(() {}),
                          child: CheckboxWidget(
                            containerBorderColor: _model.group2
                                            .where((e) => e == '4')
                                            .toList()
                                            .firstOrNull !=
                                        null &&
                                    _model.group2
                                            .where((e) => e == '4')
                                            .toList()
                                            .firstOrNull !=
                                        ''
                                ? FlutterFlowTheme.of(context).colorsBlue
                                : FlutterFlowTheme.of(context).gray300,
                            containerRadius: 12.0,
                            innerPadding: 16.0,
                            checkboxColor:
                                FlutterFlowTheme.of(context).colorsBlue,
                            checkboxSize: 28.0,
                            checkboxLabel: 'Checked Item',
                            labelSize: 16.0,
                            showLinkButton: false,
                            isRadioButton: true,
                            itemValue: '4',
                            selectionGroup: _model.group2,
                            checkboxAlignment: CheckboxAlignment.mid,
                            onTapAction: () async {
                              _model.group2 = [];
                              _model.addToGroup2('4');
                              safeSetState(() {});
                            },
                            onLinkBtnTapAction: () async {},
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 0.0),
                      child: Text(
                        'Checkbox variations',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              fontSize: 16.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
                      child: wrapWithModel(
                        model: _model.checkboxModel5,
                        updateCallback: () => safeSetState(() {}),
                        child: CheckboxWidget(
                          containerBorderColor: _model.group3
                                          .where((e) => e == '1')
                                          .toList()
                                          .firstOrNull !=
                                      null &&
                                  _model.group3
                                          .where((e) => e == '1')
                                          .toList()
                                          .firstOrNull !=
                                      ''
                              ? FlutterFlowTheme.of(context).colorsBlue
                              : FlutterFlowTheme.of(context).gray300,
                          containerRadius: 12.0,
                          innerPadding: 16.0,
                          checkboxColor:
                              FlutterFlowTheme.of(context).colorsBlue,
                          checkboxSize: 20.0,
                          checkboxLabel: 'Title',
                          labelSize: 16.0,
                          showLinkButton: false,
                          isRadioButton: false,
                          itemValue: '1',
                          selectionGroup: _model.group3,
                          checkboxAlignment: CheckboxAlignment.mid,
                          checkboxIconSize: 12.0,
                          onTapAction: () async {
                            if (_model.group3
                                        .where((e) => e == '1')
                                        .toList()
                                        .firstOrNull !=
                                    null &&
                                _model.group3
                                        .where((e) => e == '1')
                                        .toList()
                                        .firstOrNull !=
                                    '') {
                              _model.removeFromGroup3('1');
                              safeSetState(() {});
                            } else {
                              _model.addToGroup3('1');
                              safeSetState(() {});
                            }
                          },
                          onLinkBtnTapAction: () async {},
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
                      child: wrapWithModel(
                        model: _model.checkboxModel6,
                        updateCallback: () => safeSetState(() {}),
                        child: CheckboxWidget(
                          containerBorderColor: _model.group3
                                          .where((e) => e == '2')
                                          .toList()
                                          .firstOrNull !=
                                      null &&
                                  _model.group3
                                          .where((e) => e == '2')
                                          .toList()
                                          .firstOrNull !=
                                      ''
                              ? FlutterFlowTheme.of(context).colorsBlue
                              : FlutterFlowTheme.of(context).gray300,
                          containerRadius: 12.0,
                          innerPadding: 16.0,
                          checkboxColor:
                              FlutterFlowTheme.of(context).colorsBlue,
                          checkboxSize: 20.0,
                          checkboxLabel: 'Title',
                          checkboxSubLabel: 'Some description goes here..',
                          labelSize: 16.0,
                          showLinkButton: true,
                          isRadioButton: false,
                          itemValue: '2',
                          selectionGroup: _model.group3,
                          checkboxAlignment: CheckboxAlignment.top,
                          checkboxIconSize: 12.0,
                          onTapAction: () async {
                            if (_model.group3
                                        .where((e) => e == '2')
                                        .toList()
                                        .firstOrNull !=
                                    null &&
                                _model.group3
                                        .where((e) => e == '2')
                                        .toList()
                                        .firstOrNull !=
                                    '') {
                              _model.removeFromGroup3('2');
                              safeSetState(() {});
                            } else {
                              _model.addToGroup3('2');
                              safeSetState(() {});
                            }
                          },
                          onLinkBtnTapAction: () async {},
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
                      child: wrapWithModel(
                        model: _model.checkboxModel7,
                        updateCallback: () => safeSetState(() {}),
                        child: CheckboxWidget(
                          containerBorderColor: _model.group3
                                          .where((e) => e == '3')
                                          .toList()
                                          .firstOrNull !=
                                      null &&
                                  _model.group3
                                          .where((e) => e == '3')
                                          .toList()
                                          .firstOrNull !=
                                      ''
                              ? FlutterFlowTheme.of(context).colorsBlue
                              : FlutterFlowTheme.of(context).gray300,
                          containerRadius: 12.0,
                          innerPadding: 16.0,
                          checkboxColor:
                              FlutterFlowTheme.of(context).colorsBlue,
                          checkboxSize: 20.0,
                          checkboxLabel: 'Short text and photo option one',
                          checkboxSubLabel: 'Some description goes here..',
                          labelSize: 16.0,
                          imageSize: 68.0,
                          imageUrl: random_data.randomImageUrl(
                            0,
                            0,
                          ),
                          showLinkButton: true,
                          isRadioButton: false,
                          itemValue: '3',
                          selectionGroup: _model.group3,
                          checkboxAlignment: CheckboxAlignment.top,
                          checkboxIconSize: 12.0,
                          onTapAction: () async {
                            if (_model.group3
                                        .where((e) => e == '3')
                                        .toList()
                                        .firstOrNull !=
                                    null &&
                                _model.group3
                                        .where((e) => e == '3')
                                        .toList()
                                        .firstOrNull !=
                                    '') {
                              _model.removeFromGroup3('3');
                              safeSetState(() {});
                            } else {
                              _model.addToGroup3('3');
                              safeSetState(() {});
                            }
                          },
                          onLinkBtnTapAction: () async {},
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
                      child: wrapWithModel(
                        model: _model.checkboxModel8,
                        updateCallback: () => safeSetState(() {}),
                        child: CheckboxWidget(
                          containerBorderColor: Colors.transparent,
                          containerRadius: 0.0,
                          innerPadding: 0.0,
                          checkboxColor:
                              FlutterFlowTheme.of(context).colorsBlue,
                          checkboxSize: 20.0,
                          checkboxLabel: 'CHECKED ITEM',
                          labelSize: 16.0,
                          showLinkButton: false,
                          isRadioButton: false,
                          itemValue: '1',
                          selectionGroup: _model.group1,
                          checkboxAlignment: CheckboxAlignment.mid,
                          checkboxIconSize: 12.0,
                          onTapAction: () async {
                            if (_model.group1
                                        .where((e) => e == '1')
                                        .toList()
                                        .firstOrNull !=
                                    null &&
                                _model.group1
                                        .where((e) => e == '1')
                                        .toList()
                                        .firstOrNull !=
                                    '') {
                              _model.removeFromGroup1('1');
                              safeSetState(() {});
                            } else {
                              _model.addToGroup1('1');
                              safeSetState(() {});
                            }
                          },
                          onLinkBtnTapAction: () async {},
                        ),
                      ),
                    ),
                  ]
                      .addToStart(SizedBox(height: 24.0))
                      .addToEnd(SizedBox(height: 24.0)),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
