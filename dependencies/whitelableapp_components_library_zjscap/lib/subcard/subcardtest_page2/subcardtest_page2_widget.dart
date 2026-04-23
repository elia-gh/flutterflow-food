import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/progress_bar/slider_progress_bar_with_label/slider_progress_bar_with_label_widget.dart';
import '/subcard/subcard_med_plan_list/subcard_med_plan_list_widget.dart';
import '/subcard/subcard_small_reps/subcard_small_reps_widget.dart';
import '/subcard/subcard_xl_sets/subcard_xl_sets_widget.dart';
import '/subcard/subcard_xl_water_settings/subcard_xl_water_settings_widget.dart';
import '/subcard/subcard_xs/subcard_xs_widget.dart';
import '/subcard/subcard_xs_action_selection_no_bg/subcard_xs_action_selection_no_bg_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'subcardtest_page2_model.dart';
export 'subcardtest_page2_model.dart';

class SubcardtestPage2Widget extends StatefulWidget {
  const SubcardtestPage2Widget({super.key});

  static String routeName = 'SubcardtestPage2';
  static String routePath = '/subcardtestPage2';
  static void maybeSetRouteName(String? updatedRouteName) =>
      routeName = updatedRouteName ?? routeName;
  static void maybeSetRoutePath(String? updatedRoutePath) =>
      routePath = updatedRoutePath ?? routePath;

  @override
  State<SubcardtestPage2Widget> createState() => _SubcardtestPage2WidgetState();
}

class _SubcardtestPage2WidgetState extends State<SubcardtestPage2Widget> {
  late SubcardtestPage2Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SubcardtestPage2Model());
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
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsets.all(12.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Builder(
                    builder: (context) {
                      final planRow = FFAppState().planOptions.toList();

                      return ListView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        itemCount: planRow.length,
                        itemBuilder: (context, planRowIndex) {
                          final planRowItem = planRow[planRowIndex];
                          return wrapWithModel(
                            model: _model.subcardMedPlanListModels.getModel(
                              planRowItem,
                              planRowIndex,
                            ),
                            updateCallback: () => safeSetState(() {}),
                            child: SubcardMedPlanListWidget(
                              key: Key(
                                'Keyv68_${planRowItem}',
                              ),
                              labelName: planRowItem,
                            ),
                          );
                        },
                      );
                    },
                  ),
                  Container(
                    width: 347.5,
                    height: 342.09,
                    decoration: BoxDecoration(
                      color: Color(0x33FFFFFF),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 11.9,
                          color: Color(0x08000000),
                          offset: Offset(
                            0.0,
                            4.0,
                          ),
                        )
                      ],
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(16.0),
                        bottomRight: Radius.circular(16.0),
                      ),
                    ),
                    child: wrapWithModel(
                      model: _model.subcardXlWaterSettingsModel,
                      updateCallback: () => safeSetState(() {}),
                      child: SubcardXlWaterSettingsWidget(
                        currentAmount: '1000 ml',
                        totalAmount: 'of 5000 ml',
                        waterSettingsAction: () async {
                          await showDialog(
                            context: context,
                            builder: (alertDialogContext) {
                              return WebViewAware(
                                child: AlertDialog(
                                  title: Text('Alert'),
                                  content: Text('Water Settings Redirection'),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(alertDialogContext),
                                      child: Text('Ok'),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                        addWaterAction: () async {
                          await showDialog(
                            context: context,
                            builder: (alertDialogContext) {
                              return WebViewAware(
                                child: AlertDialog(
                                  title: Text('Alert'),
                                  content: Text('Add Water Redirection'),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(alertDialogContext),
                                      child: Text('Ok'),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 12.0, 0.0),
                    child: wrapWithModel(
                      model: _model.subcardXsModel1,
                      updateCallback: () => safeSetState(() {}),
                      child: SubcardXsWidget(
                        subcardLabel: 'Improve  in 3 steps',
                        buttonText: 'Insight',
                        badgeColor: FlutterFlowTheme.of(context).buttonPrimary1,
                        badgeTextColor:
                            FlutterFlowTheme.of(context).secondaryBackground,
                        action: () async {
                          await showDialog(
                            context: context,
                            builder: (alertDialogContext) {
                              return WebViewAware(
                                child: AlertDialog(
                                  title: Text('Alert'),
                                  content: Text('Redirect to another page'),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(alertDialogContext),
                                      child: Text('Ok'),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 12.0, 0.0),
                    child: wrapWithModel(
                      model: _model.subcardXsModel2,
                      updateCallback: () => safeSetState(() {}),
                      child: SubcardXsWidget(
                        subcardLabel: 'You can eat this food',
                        buttonText: 'Success',
                        badgeColor: FlutterFlowTheme.of(context).badgeGreen,
                        badgeTextColor:
                            FlutterFlowTheme.of(context).secondaryBackground,
                        action: () async {
                          await showDialog(
                            context: context,
                            builder: (alertDialogContext) {
                              return WebViewAware(
                                child: AlertDialog(
                                  title: Text('Alert'),
                                  content: Text('Redirect to another page'),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(alertDialogContext),
                                      child: Text('Ok'),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 12.0, 0.0),
                    child: wrapWithModel(
                      model: _model.subcardXsModel3,
                      updateCallback: () => safeSetState(() {}),
                      child: SubcardXsWidget(
                        subcardLabel: 'Celery and Nuts',
                        buttonText: 'Avoid',
                        badgeColor: FlutterFlowTheme.of(context).progressAvoid,
                        badgeTextColor:
                            FlutterFlowTheme.of(context).secondaryBackground,
                        action: () async {
                          await showDialog(
                            context: context,
                            builder: (alertDialogContext) {
                              return WebViewAware(
                                child: AlertDialog(
                                  title: Text('Alert'),
                                  content: Text('Redirect to another page'),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(alertDialogContext),
                                      child: Text('Ok'),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ),
                  wrapWithModel(
                    model: _model.subcardSmallRepsModel,
                    updateCallback: () => safeSetState(() {}),
                    child: SubcardSmallRepsWidget(
                      buttonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                title: Text('Alert'),
                                content: Text('Some action here'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10.0),
                    child: Stack(
                      children: [
                        Align(
                          alignment: AlignmentDirectional(0.0, 1.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 290.0, 0.0, 0.0),
                            child: Container(
                              width: MediaQuery.sizeOf(context).width * 3.43,
                              height: 54.0,
                              decoration: BoxDecoration(
                                color: Color(0x33FFFFFF),
                                boxShadow: [
                                  BoxShadow(
                                    blurRadius: 11.9,
                                    color: Color(0x08000000),
                                    offset: Offset(
                                      0.0,
                                      4.0,
                                    ),
                                  )
                                ],
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(12.0),
                                  bottomRight: Radius.circular(12.0),
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 12.0, 0.0, 0.0),
                                child: wrapWithModel(
                                  model:
                                      _model.subcardXsActionSelectionNoBgModel,
                                  updateCallback: () => safeSetState(() {}),
                                  child: SubcardXsActionSelectionNoBgWidget(
                                    subCardLabel1: 'Add Recipes',
                                    subCardLabel2: 'View Recipes',
                                    subCardLabel3: 'Delete Recipes',
                                    subCardLabel1Action: () async {
                                      await showDialog(
                                        context: context,
                                        builder: (alertDialogContext) {
                                          return WebViewAware(
                                            child: AlertDialog(
                                              title: Text('Alert'),
                                              content: Text('Success'),
                                              actions: [
                                                TextButton(
                                                  onPressed: () =>
                                                      Navigator.pop(
                                                          alertDialogContext),
                                                  child: Text('Ok'),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    subCardLabel2Action: () async {
                                      await showDialog(
                                        context: context,
                                        builder: (alertDialogContext) {
                                          return WebViewAware(
                                            child: AlertDialog(
                                              title: Text('Alert'),
                                              content: Text('View Recipe'),
                                              actions: [
                                                TextButton(
                                                  onPressed: () =>
                                                      Navigator.pop(
                                                          alertDialogContext),
                                                  child: Text('Ok'),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    subCardLabel3Action: () async {
                                      await showDialog(
                                        context: context,
                                        builder: (alertDialogContext) {
                                          return WebViewAware(
                                            child: AlertDialog(
                                              title: Text('Alert'),
                                              content: Text('Delete Recipe'),
                                              actions: [
                                                TextButton(
                                                  onPressed: () =>
                                                      Navigator.pop(
                                                          alertDialogContext),
                                                  child: Text('Ok'),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Container(
                          height: 300.0,
                          decoration: BoxDecoration(),
                          child: wrapWithModel(
                            model: _model.subcardXlSetsModel,
                            updateCallback: () => safeSetState(() {}),
                            child: SubcardXlSetsWidget(
                              icon: Icon(
                                Icons.ten_k_outlined,
                                size: 14.0,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    height: 84.0,
                    decoration: BoxDecoration(
                      color: Color(0x33FFFFFF),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 11.9,
                          color: Color(0x08000000),
                          offset: Offset(
                            0.0,
                            4.0,
                          ),
                        )
                      ],
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(12.0),
                        bottomRight: Radius.circular(12.0),
                      ),
                    ),
                    child: wrapWithModel(
                      model: _model.sliderProgressBarWithLabelModel,
                      updateCallback: () => safeSetState(() {}),
                      child: SliderProgressBarWithLabelWidget(
                        initialValue: 0.0,
                        minValue: 0.0,
                        maxValue: 10.0,
                        activeColor:
                            FlutterFlowTheme.of(context).buttonPrimary1,
                        inactiveColor: FlutterFlowTheme.of(context).gray300,
                        leftLabel: 'It sucked',
                        leftLabelFontSize: 12.0,
                        leftLabelFontColor:
                            FlutterFlowTheme.of(context).secondaryText,
                        rightLabel: 'Awesome',
                        rightLabelFontSize: 12.0,
                        rightLabelFontColor:
                            FlutterFlowTheme.of(context).secondaryText,
                      ),
                    ),
                  ),
                ].divide(SizedBox(height: 30.0)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
