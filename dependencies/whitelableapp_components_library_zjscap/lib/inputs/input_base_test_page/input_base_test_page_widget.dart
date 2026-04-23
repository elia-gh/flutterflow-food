import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/inputs/primary_selection_card/primary_selection_card_widget.dart';
import '/inputs/secondary_selection_card/secondary_selection_card_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'input_base_test_page_model.dart';
export 'input_base_test_page_model.dart';

class InputBaseTestPageWidget extends StatefulWidget {
  const InputBaseTestPageWidget({super.key});

  static String routeName = 'InputBaseTestPage';
  static String routePath = '/inputBaseTestPage';
  static void maybeSetRouteName(String? updatedRouteName) =>
      routeName = updatedRouteName ?? routeName;
  static void maybeSetRoutePath(String? updatedRoutePath) =>
      routePath = updatedRoutePath ?? routePath;

  @override
  State<InputBaseTestPageWidget> createState() =>
      _InputBaseTestPageWidgetState();
}

class _InputBaseTestPageWidgetState extends State<InputBaseTestPageWidget> {
  late InputBaseTestPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => InputBaseTestPageModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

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
          automaticallyImplyLeading: false,
          title: Text(
            'Page Title',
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
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).strokeSecondary,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Container(
                  width: MediaQuery.sizeOf(context).width * 1.0,
                  height: 100.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).strokeSecondary,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: wrapWithModel(
                          model: _model.primarySelectionCardModel,
                          updateCallback: () => safeSetState(() {}),
                          child: PrimarySelectionCardWidget(
                            title: 'Beginner',
                            description:
                                'I have never lifted weights or just started to learn over the last 6 months',
                            isSelected: FFAppState().testRowData,
                            onTap: () async {
                              FFAppState().testRowData =
                                  !FFAppState().testRowData;
                              safeSetState(() {});
                              safeSetState(() {
                                _model.primarySelectionCardModel.checkboxValue =
                                    !_model.primarySelectionCardModel
                                        .checkboxValue!;
                              });
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: double.infinity,
                  height: 171.1,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).strokeSecondary,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(10.0),
                        child: wrapWithModel(
                          model: _model.secondarySelectionCardModel1,
                          updateCallback: () => safeSetState(() {}),
                          child: SecondarySelectionCardWidget(
                            title: '1 day / week',
                            isSelected: FFAppState().testRowData,
                            width: MediaQuery.sizeOf(context).width * 0.44,
                            height: 100.0,
                            onTap: () async {
                              FFAppState().testRowData =
                                  !FFAppState().testRowData;
                              safeSetState(() {});
                            },
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(10.0),
                        child: wrapWithModel(
                          model: _model.secondarySelectionCardModel2,
                          updateCallback: () => safeSetState(() {}),
                          child: SecondarySelectionCardWidget(
                            title: '1 day / week',
                            isSelected: FFAppState().testRowData,
                            width: MediaQuery.sizeOf(context).width * 0.44,
                            height: 100.0,
                            onTap: () async {
                              FFAppState().testRowData =
                                  !FFAppState().testRowData;
                              safeSetState(() {});
                            },
                          ),
                        ),
                      ),
                    ],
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
