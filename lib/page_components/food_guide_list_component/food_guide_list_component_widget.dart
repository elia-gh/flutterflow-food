import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:async';
import 'package:whitelableapp_components_library_zjscap/cards/food_overview_single_card/food_overview_single_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'food_guide_list_component_model.dart';
export 'food_guide_list_component_model.dart';

class FoodGuideListComponentWidget extends StatefulWidget {
  const FoodGuideListComponentWidget({
    super.key,
    bool? isFavorited,
    this.header,
    this.foodGuideDetailsAction,
  }) : this.isFavorited = isFavorited ?? false;

  final bool isFavorited;
  final Widget Function()? header;
  final Future Function(String? image, String? title, String? description,
      List<String>? tips)? foodGuideDetailsAction;

  @override
  State<FoodGuideListComponentWidget> createState() =>
      _FoodGuideListComponentWidgetState();
}

class _FoodGuideListComponentWidgetState
    extends State<FoodGuideListComponentWidget> {
  late FoodGuideListComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodGuideListComponentModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.isFavorited = widget.isFavorited;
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
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokeCardPrimary,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 0.0),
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
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    FlutterFlowTheme.of(context).bGFrameGradientTop,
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
                ),
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
                child: FutureBuilder<ApiCallResponse>(
                  future: (_model.apiRequestCompleter ??=
                          Completer<ApiCallResponse>()
                            ..complete(FoodGuideGroup.getFoodGuideCall.call()))
                      .future,
                  builder: (context, snapshot) {
                    // Customize what your widget looks like when it's loading.
                    if (!snapshot.hasData) {
                      return Center(
                        child: SizedBox(
                          width: 50.0,
                          height: 50.0,
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              FlutterFlowTheme.of(context).buttonPrimary1,
                            ),
                          ),
                        ),
                      );
                    }
                    final listViewGetFoodGuideResponse = snapshot.data!;

                    return Builder(
                      builder: (context) {
                        final foodGuideRow = FoodGuideGroup.getFoodGuideCall
                                .foodGuideList(
                                  listViewGetFoodGuideResponse.jsonBody,
                                )
                                ?.toList() ??
                            [];

                        return RefreshIndicator(
                          color: FlutterFlowTheme.of(context).buttonPrimary1,
                          onRefresh: () async {
                            safeSetState(
                                () => _model.apiRequestCompleter = null);
                            await _model.waitForApiRequestCompleted();
                          },
                          child: ListView.separated(
                            padding: EdgeInsets.fromLTRB(
                              0,
                              0,
                              0,
                              16.0,
                            ),
                            scrollDirection: Axis.vertical,
                            itemCount: foodGuideRow.length,
                            separatorBuilder: (_, __) => SizedBox(height: 16.0),
                            itemBuilder: (context, foodGuideRowIndex) {
                              final foodGuideRowItem =
                                  foodGuideRow[foodGuideRowIndex];
                              return InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  await widget.foodGuideDetailsAction?.call(
                                    '${(String input) {
                                      return input.replaceAll(
                                          RegExp(r"dev-\s*"), "");
                                    }(getJsonField(
                                      foodGuideRowItem,
                                      r'''$.imageUrl''',
                                    ).toString())}${getJsonField(
                                      foodGuideRowItem,
                                      r'''$.images[0]''',
                                    ).toString()}',
                                    getJsonField(
                                      foodGuideRowItem,
                                      r'''$.title''',
                                    ).toString(),
                                    getJsonField(
                                      foodGuideRowItem,
                                      r'''$.texts[0]''',
                                    ).toString(),
                                    (getJsonField(
                                      foodGuideRowItem,
                                      r'''$.tips''',
                                      true,
                                    ) as List?)
                                        ?.map<String>((e) => e.toString())
                                        .toList()
                                        .cast<String>(),
                                  );
                                },
                                child: whitelableapp_components_library_zjscap
                                    .FoodOverviewSingleCardWidget(
                                  key: Key(
                                      'Keyc8g_${foodGuideRowIndex}_of_${foodGuideRow.length}'),
                                  title: getJsonField(
                                    foodGuideRowItem,
                                    r'''$.title''',
                                  ).toString(),
                                  image: valueOrDefault<String>(
                                    '${(String input) {
                                      return input.replaceAll(
                                          RegExp(r"dev-\s*"), "");
                                    }(getJsonField(
                                      foodGuideRowItem,
                                      r'''$.imageUrl''',
                                    ).toString())}${getJsonField(
                                      foodGuideRowItem,
                                      r'''$.images[0]''',
                                    ).toString()}',
                                    'https://image-resizer.shae.ai/ph360/food/guide/VegetablesInGeneral.jpg',
                                  ),
                                  itemDescription: getJsonField(
                                    foodGuideRowItem,
                                    r'''$.texts[0]''',
                                  ).toString(),
                                  bgCardColorLeft: FlutterFlowTheme.of(context)
                                      .bGCardPrimary1,
                                  bgCardColorRight: FlutterFlowTheme.of(context)
                                      .bGCardPrimary2,
                                  favoriteIconAction: () async {
                                    _model.isFavorited =
                                        !(_model.isFavorited ?? true);
                                    safeSetState(() {});
                                  },
                                ),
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
          ),
        ].divide(SizedBox(height: 10.0)),
      ),
    );
  }
}
