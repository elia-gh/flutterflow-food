import '/backend/api_requests/api_calls.dart';
import '/components/meal_schedule_card/meal_schedule_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'food_chrono_component_model.dart';
export 'food_chrono_component_model.dart';

class FoodChronoComponentWidget extends StatefulWidget {
  const FoodChronoComponentWidget({
    super.key,
    this.header,
  });

  final Widget Function()? header;

  @override
  State<FoodChronoComponentWidget> createState() =>
      _FoodChronoComponentWidgetState();
}

class _FoodChronoComponentWidgetState extends State<FoodChronoComponentWidget> {
  late FoodChronoComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodChronoComponentModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.bestTimesResult =
          await ChronobiologyGroup.getBestTimesForUserCall.call();

      _model.dataList = ChronobiologyGroup.getBestTimesForUserCall
          .list(
            (_model.bestTimesResult?.jsonBody ?? ''),
          )!
          .toList()
          .cast<dynamic>();
      safeSetState(() {});
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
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
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).bGGradientTop2,
            FlutterFlowTheme.of(context).bGGradientBottom2
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(0.0, -1.0),
          end: AlignmentDirectional(0, 1.0),
        ),
      ),
      child: SingleChildScrollView(
        primary: false,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                    child: Builder(builder: (_) {
                      return widget.header != null
                          ? widget.header!()
                          : SizedBox.shrink();
                    }),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 4.0, 0.0, 0.0),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 25.0,
                      color: FlutterFlowTheme.of(context).dropShadowM,
                      offset: Offset(
                        0.0,
                        0.0,
                      ),
                      spreadRadius: 2.0,
                    )
                  ],
                  gradient: LinearGradient(
                    colors: [
                      FlutterFlowTheme.of(context).bgGradientframeTop100,
                      FlutterFlowTheme.of(context).bgGradientframeBottom100
                    ],
                    stops: [0.0, 1.0],
                    begin: AlignmentDirectional(0.0, -1.0),
                    end: AlignmentDirectional(0, 1.0),
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16.0),
                    topRight: Radius.circular(16.0),
                  ),
                  border: Border.all(
                    color: FlutterFlowTheme.of(context).strokeCardPrimary,
                    width: 2.0,
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(24.0),
                              topRight: Radius.circular(24.0),
                            ),
                            border: Border.all(
                              color: Colors.transparent,
                              width: 2.0,
                            ),
                          ),
                          child: Container(
                            width: MediaQuery.sizeOf(context).width * 1.0,
                            height: 300.0,
                            child: custom_widgets.Timeline(
                              width: MediaQuery.sizeOf(context).width * 1.0,
                              height: 300.0,
                              timelineData: _model.dataList,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 30.0),
                        child: Builder(
                          builder: (context) {
                            final listDataRow =
                                ChronobiologyGroup.getBestTimesForUserCall
                                        .list(
                                          (_model.bestTimesResult?.jsonBody ??
                                              ''),
                                        )
                                        ?.toList() ??
                                    [];

                            return ListView.builder(
                              padding: EdgeInsets.zero,
                              primary: false,
                              shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              itemCount: listDataRow.length,
                              itemBuilder: (context, listDataRowIndex) {
                                final listDataRowItem =
                                    listDataRow[listDataRowIndex];
                                return MealScheduleCardWidget(
                                  key: Key(
                                      'Key26f_${listDataRowIndex}_of_${listDataRow.length}'),
                                  title: getJsonField(
                                    listDataRowItem,
                                    r'''$.activity''',
                                  ).toString(),
                                  subtitle: 'Between ${getJsonField(
                                    listDataRowItem,
                                    r'''$.from_formatted''',
                                  ).toString()} to ${getJsonField(
                                    listDataRowItem,
                                    r'''$.til_formatted''',
                                  ).toString()}',
                                  description: getJsonField(
                                    listDataRowItem,
                                    r'''$.text''',
                                  ).toString(),
                                );
                              },
                            );
                          },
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
    );
  }
}
