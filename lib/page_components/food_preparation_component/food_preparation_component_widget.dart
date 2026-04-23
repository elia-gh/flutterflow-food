import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'dart:async';
import 'package:whitelableapp_components_library_zjscap/cards/food_card/food_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'food_preparation_component_model.dart';
export 'food_preparation_component_model.dart';

class FoodPreparationComponentWidget extends StatefulWidget {
  const FoodPreparationComponentWidget({
    super.key,
    this.header,
    this.foodPreparationCardAction,
  });

  final Widget Function()? header;
  final Future Function(dynamic prepData)? foodPreparationCardAction;

  @override
  State<FoodPreparationComponentWidget> createState() =>
      _FoodPreparationComponentWidgetState();
}

class _FoodPreparationComponentWidgetState
    extends State<FoodPreparationComponentWidget> {
  late FoodPreparationComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodPreparationComponentModel());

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
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 10.0),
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
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: FutureBuilder<ApiCallResponse>(
                  future: (_model.apiRequestCompleter ??=
                          Completer<ApiCallResponse>()
                            ..complete(FoodGuideGroup
                                .getListOfFoodPreparationsForUserCall
                                .call()))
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
                    final listViewGetListOfFoodPreparationsForUserResponse =
                        snapshot.data!;

                    return Builder(
                      builder: (context) {
                        final foodPrepRow =
                            FoodGuideGroup.getListOfFoodPreparationsForUserCall
                                    .foodPrepList(
                                      listViewGetListOfFoodPreparationsForUserResponse
                                          .jsonBody,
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
                            itemCount: foodPrepRow.length,
                            separatorBuilder: (_, __) => SizedBox(height: 16.0),
                            itemBuilder: (context, foodPrepRowIndex) {
                              final foodPrepRowItem =
                                  foodPrepRow[foodPrepRowIndex];
                              return Opacity(
                                opacity: 0.7,
                                child: whitelableapp_components_library_zjscap
                                    .FoodCardWidget(
                                  key: Key(
                                      'Keysgc_${foodPrepRowIndex}_of_${foodPrepRow.length}'),
                                  imageSize: 60.0,
                                  imageRadius: 6.0,
                                  image: getJsonField(
                                    foodPrepRowItem,
                                    r'''$.image''',
                                  ).toString(),
                                  itemName: getJsonField(
                                    foodPrepRowItem,
                                    r'''$.title''',
                                  ).toString(),
                                  foodStatus: (String input) {
                                    return input
                                        .toLowerCase()
                                        .replaceFirstMapped(RegExp(r'^\w'),
                                            (m) => m.group(0)!.toUpperCase());
                                  }(getJsonField(
                                    foodPrepRowItem,
                                    r'''$.user_importance_text''',
                                  ).toString()),
                                  progressValue: valueOrDefault<double>(
                                    functions.getFoodImportancePercentage(
                                        getJsonField(
                                      foodPrepRowItem,
                                      r'''$.user_importance_val''',
                                    )),
                                    1.0,
                                  ),
                                  isFavourite: false,
                                  favIconAppear: true,
                                  bgGradientLeft: FlutterFlowTheme.of(context)
                                      .bGCardPrimary1,
                                  bgGradientRight: FlutterFlowTheme.of(context)
                                      .bGCardPrimary2,
                                  onFavouriteTapAction: () async {},
                                  onCardTapAction: () async {
                                    await widget.foodPreparationCardAction
                                        ?.call(
                                      getJsonField(
                                        foodPrepRowItem,
                                        r'''$''',
                                      ),
                                    );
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
