import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/list_items/nutrition_breakdown_list/nutrition_breakdown_list_widget.dart';
import '/list_items/plan_list/plan_list_widget.dart';
import '/list_items/reps/reps_widget.dart';
import '/list_items/sets/sets_widget.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'list_item_test_model.dart';
export 'list_item_test_model.dart';

class ListItemTestWidget extends StatefulWidget {
  const ListItemTestWidget({super.key});

  static String routeName = 'ListItemTest';
  static String routePath = '/listItemTest';
  static void maybeSetRouteName(String? updatedRouteName) =>
      routeName = updatedRouteName ?? routeName;
  static void maybeSetRoutePath(String? updatedRoutePath) =>
      routePath = updatedRoutePath ?? routePath;

  @override
  State<ListItemTestWidget> createState() => _ListItemTestWidgetState();
}

class _ListItemTestWidgetState extends State<ListItemTestWidget> {
  late ListItemTestModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListItemTestModel());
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
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Padding(
                  padding: EdgeInsets.all(12.0),
                  child: Builder(
                    builder: (context) {
                      final planList = FFAppState().testPlan.toList();

                      return ListView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        itemCount: planList.length,
                        itemBuilder: (context, planListIndex) {
                          final planListItem = planList[planListIndex];
                          return Container(
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                _model.selectedPlan = getJsonField(
                                  planListItem,
                                  r'''$.plan''',
                                ).toString();
                                safeSetState(() {});
                              },
                              child: PlanListWidget(
                                key: Key(
                                    'Key3nt_${planListIndex}_of_${planList.length}'),
                                plan: getJsonField(
                                  planListItem,
                                  r'''$.plan''',
                                ).toString(),
                                date: '12/02/25',
                                modeOfPayment: 'Credit Card',
                                price: getJsonField(
                                  planListItem,
                                  r'''$.amount''',
                                ).toString(),
                                selectedPlan: _model.selectedPlan,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
                wrapWithModel(
                  model: _model.nutritionBreakdownListModel,
                  updateCallback: () => safeSetState(() {}),
                  child: NutritionBreakdownListWidget(
                    nutrientCategory: 'Carbohrydates',
                    nutrientCategoryAmount: '10',
                    subcategory: FFAppState().nutrientTest,
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  child: wrapWithModel(
                    model: _model.repsModel,
                    updateCallback: () => safeSetState(() {}),
                    child: RepsWidget(
                      noOfSets: 2,
                      time: '01:00',
                      icon: Icon(
                        FFIcons.kdotsthreevertical,
                        color: FlutterFlowTheme.of(context).iconSecondary,
                        size: 16.0,
                      ),
                      iconAction: () async {},
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 8.0, 16.0, 8.0),
                  child: wrapWithModel(
                    model: _model.setsModel,
                    updateCallback: () => safeSetState(() {}),
                    updateOnChange: true,
                    child: SetsWidget(
                      labelText: 'SETS',
                      typeOfValue: 'kg',
                    ),
                  ),
                ),
                Container(
                  width: double.infinity,
                  height: 45.0,
                  child: custom_widgets.RepsSelectionWidgetForList(
                    width: double.infinity,
                    height: 45.0,
                    repsList: FFAppState().repsList,
                    weightsList: FFAppState().weightsList,
                  ),
                ),
              ].divide(SizedBox(height: 10.0)),
            ),
          ),
        ),
      ),
    );
  }
}
