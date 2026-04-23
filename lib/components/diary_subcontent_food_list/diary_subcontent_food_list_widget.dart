import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:whitelableapp_components_library_zjscap/buttons/icon_button/icon_button_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/small_list_card/small_list_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'diary_subcontent_food_list_model.dart';
export 'diary_subcontent_food_list_model.dart';

class DiarySubcontentFoodListWidget extends StatefulWidget {
  const DiarySubcontentFoodListWidget({
    super.key,
    this.leftIcon,
    this.title,
    this.subtitle,
    this.rightText,
    this.buttonAction,
    this.editIconAction,
    required this.foodIdList,
    this.date,
    bool? isEditIconVisible,
    this.addFoodAction,
    this.rightIcon,
  }) : this.isEditIconVisible = isEditIconVisible ?? false;

  final Widget? leftIcon;
  final String? title;
  final String? subtitle;
  final String? rightText;
  final Future Function()? buttonAction;
  final Future Function()? editIconAction;
  final List<String>? foodIdList;
  final String? date;
  final bool isEditIconVisible;
  final Future Function()? addFoodAction;
  final Widget? rightIcon;

  @override
  State<DiarySubcontentFoodListWidget> createState() =>
      _DiarySubcontentFoodListWidgetState();
}

class _DiarySubcontentFoodListWidgetState
    extends State<DiarySubcontentFoodListWidget> {
  late DiarySubcontentFoodListModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DiarySubcontentFoodListModel());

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
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).bGCardSubcard1,
        boxShadow: [
          BoxShadow(
            blurRadius: 4.0,
            color: FlutterFlowTheme.of(context).dropShadowS2,
            offset: Offset(
              2.0,
              2.0,
            ),
            spreadRadius: 0.0,
          )
        ],
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokePrimary,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Container(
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
              borderRadius: BorderRadius.circular(15.0),
              border: Border.all(
                color: FlutterFlowTheme.of(context).strokeSecondary,
                width: 1.0,
              ),
            ),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 10.0, 16.0, 10.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      whitelableapp_components_library_zjscap_util
                          .wrapWithModel(
                        model: _model.iconButtonModel,
                        updateCallback: () => safeSetState(() {}),
                        child: whitelableapp_components_library_zjscap
                            .IconButtonWidget(
                          buttonDiameter: 28.0,
                          borderColor: FlutterFlowTheme.of(context)
                              .strokeButtonSecondary,
                          innerPadding: 2.0,
                          isGradient: true,
                          buttonIcon: widget.leftIcon,
                          gradientColor1:
                              FlutterFlowTheme.of(context).bGPopupGradientTop,
                          gradientColor2: FlutterFlowTheme.of(context)
                              .bGPopupGradientBottom,
                          isDisabled: false,
                          gradientAngleDegrees: 270.0,
                          buttonGradientColorLeft:
                              FlutterFlowTheme.of(context).bGPopupGradientTop,
                          buttonGradientColorRight: FlutterFlowTheme.of(context)
                              .bGPopupGradientBottom,
                          onTapAction: () async {},
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 0.0, 0.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              valueOrDefault<String>(
                                widget.title,
                                'Breakfast',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Text(
                                  valueOrDefault<String>(
                                    widget.subtitle,
                                    '10:30 AM',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        color: FlutterFlowTheme.of(context)
                                            .textSecondary,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    await widget.editIconAction?.call();
                                  },
                                  child: Icon(
                                    Icons.mode_outlined,
                                    color: FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                    size: 14.0,
                                  ),
                                ),
                              ].divide(SizedBox(width: 4.0)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      if (widget.rightText != null && widget.rightText != '')
                        Text(
                          valueOrDefault<String>(
                            widget.rightText,
                            '420kcal',
                          ),
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                color:
                                    FlutterFlowTheme.of(context).textSecondary,
                                fontSize: 12.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.normal,
                              ),
                        ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 0.0, 0.0),
                        child: Icon(
                          Icons.keyboard_arrow_up,
                          color: FlutterFlowTheme.of(context).iconSecondary,
                          size: 16.0,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(15.0, 10.0, 15.0, 10.0),
            child: Builder(
              builder: (context) {
                final foodIdListRow = widget.foodIdList!.toList();

                return Column(
                  mainAxisSize: MainAxisSize.max,
                  children:
                      List.generate(foodIdListRow.length, (foodIdListRowIndex) {
                    final foodIdListRowItem = foodIdListRow[foodIdListRowIndex];
                    return FutureBuilder<ApiCallResponse>(
                      future: FoodGuideGroup.getSingleFoodCall.call(
                        id: foodIdListRowItem,
                      ),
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
                        final smallListCardGetSingleFoodResponse =
                            snapshot.data!;

                        return whitelableapp_components_library_zjscap
                            .SmallListCardWidget(
                          key: Key(
                              'Keyn6c_${foodIdListRowIndex}_of_${foodIdListRow.length}'),
                          cardLabel: valueOrDefault<String>(
                            FoodGuideGroup.getSingleFoodCall.foodName(
                              smallListCardGetSingleFoodResponse.jsonBody,
                            ),
                            'Unknown Food',
                          ),
                          cardImage: valueOrDefault<String>(
                            FoodGuideGroup.getSingleFoodCall.image(
                              smallListCardGetSingleFoodResponse.jsonBody,
                            ),
                            'https://play-lh.googleusercontent.com/JA0qswBq-iSo5HbTZyyqAEYEdQ-9JjmkNqxyCqAndO8JzHwKnRSzcGrKdhrshDxw4w',
                          ),
                          percentageValue: 0.0,
                          description: '',
                          quantity: '${valueOrDefault<String>(
                            getJsonField(
                              smallListCardGetSingleFoodResponse.jsonBody,
                              r'''$.weights[0].grams''',
                            )?.toString(),
                            '0',
                          )}g ${valueOrDefault<String>(
                            getJsonField(
                              smallListCardGetSingleFoodResponse.jsonBody,
                              r'''$.weights[0].name''',
                            )?.toString(),
                            'Unknown Unit',
                          )}',
                          minutes: '0 min.',
                          calories: '${valueOrDefault<String>(
                            getJsonField(
                              smallListCardGetSingleFoodResponse.jsonBody,
                              r'''$.props.common.kcal''',
                            )?.toString(),
                            '0',
                          )} kcal',
                          foodStatus: 'Good',
                          onCardTapAction: () async {},
                        );
                      },
                    );
                  }),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 15.0),
            child: InkWell(
              splashColor: Colors.transparent,
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () async {
                await widget.addFoodAction?.call();
              },
              child: Container(
                decoration: BoxDecoration(),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      GradientText(
                        'Add food',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              color: Colors.transparent,
                              fontSize: 16.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w500,
                            ),
                        colors: [
                          FlutterFlowTheme.of(context).buttonPrimaryDefault2,
                          FlutterFlowTheme.of(context).buttonPrimaryDefault
                        ],
                        gradientDirection: GradientDirection.ltr,
                        gradientType: GradientType.linear,
                      ),
                      Icon(
                        Icons.add,
                        color:
                            FlutterFlowTheme.of(context).buttonPrimaryDefault2,
                        size: 16.0,
                      ),
                    ].divide(SizedBox(width: 5.0)),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
