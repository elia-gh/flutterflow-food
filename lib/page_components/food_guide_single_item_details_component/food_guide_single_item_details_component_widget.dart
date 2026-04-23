import '/flutter_flow/flutter_flow_util.dart';
import 'package:whitelableapp_components_library_zjscap/cards/food_overview_single_card/food_overview_single_card_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/cards/useful_tips_default/useful_tips_default_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'food_guide_single_item_details_component_model.dart';
export 'food_guide_single_item_details_component_model.dart';

class FoodGuideSingleItemDetailsComponentWidget extends StatefulWidget {
  const FoodGuideSingleItemDetailsComponentWidget({
    super.key,
    this.title,
    this.image,
    this.description,
    this.tips,
    this.header,
  });

  final String? title;
  final String? image;
  final String? description;
  final List<String>? tips;
  final Widget Function()? header;

  @override
  State<FoodGuideSingleItemDetailsComponentWidget> createState() =>
      _FoodGuideSingleItemDetailsComponentWidgetState();
}

class _FoodGuideSingleItemDetailsComponentWidgetState
    extends State<FoodGuideSingleItemDetailsComponentWidget> {
  late FoodGuideSingleItemDetailsComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model =
        createModel(context, () => FoodGuideSingleItemDetailsComponentModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.title = widget.title;
      _model.image = widget.image;
      _model.description = widget.description;
      _model.tips = widget.tips!.toList().cast<String>();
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
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.start,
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
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 10.0, 16.0, 0.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  child: whitelableapp_components_library_zjscap_util
                      .wrapWithModel(
                    model: _model.foodOverviewSingleCardModel,
                    updateCallback: () => safeSetState(() {}),
                    child: whitelableapp_components_library_zjscap
                        .FoodOverviewSingleCardWidget(
                      title: widget.title!,
                      image: widget.image!,
                      itemDescription: '',
                      bgCardColorLeft:
                          FlutterFlowTheme.of(context).bGCardPrimary1,
                      bgCardColorRight:
                          FlutterFlowTheme.of(context).bGCardPrimary2,
                      favoriteIconAction: () async {
                        _model.isFoodFavorited = !_model.isFoodFavorited;
                        safeSetState(() {});
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 16.0),
              child: Container(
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
                    color: FlutterFlowTheme.of(context).strokeButtonSecondary,
                  ),
                ),
                child: SingleChildScrollView(
                  primary: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 8.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'ABOUT THIS FOOD',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'SF Pro Display',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          fontSize: 14.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              widget.description!,
                              style: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    letterSpacing: 0.0,
                                  ),
                            ),
                          ].divide(SizedBox(height: 12.0)),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        child: Builder(
                          builder: (context) {
                            final tipsRow = widget.tips?.toList() ?? [];

                            return ListView.separated(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              itemCount: tipsRow.length,
                              separatorBuilder: (_, __) =>
                                  SizedBox(height: 10.0),
                              itemBuilder: (context, tipsRowIndex) {
                                final tipsRowItem = tipsRow[tipsRowIndex];
                                return whitelableapp_components_library_zjscap
                                    .UsefulTipsDefaultWidget(
                                  key: Key(
                                      'Keydff_${tipsRowIndex}_of_${tipsRow.length}'),
                                  borderRadius: 18.0,
                                  icon: Icon(
                                    Icons.lightbulb_outlined,
                                    color: FlutterFlowTheme.of(context)
                                        .iconSecondary,
                                    size: 12.0,
                                  ),
                                  label: 'Useful Tips',
                                  sublabel: tipsRowItem,
                                  labelcolor:
                                      FlutterFlowTheme.of(context).textPrimary,
                                  sublabelcolor: FlutterFlowTheme.of(context)
                                      .textSecondary,
                                  containerbgcolorleft:
                                      FlutterFlowTheme.of(context)
                                          .bGCardPrimary1,
                                  containerbordercolor:
                                      FlutterFlowTheme.of(context)
                                          .strokePrimary,
                                  innerPadding: 8.0,
                                  innerBorderRadius: 12.0,
                                  hideLabel: false,
                                  iconContainerSize: 28.0,
                                  innerCirclePadding: 2.0,
                                  containerbgcolorright:
                                      FlutterFlowTheme.of(context)
                                          .bGCardPrimary2,
                                  buttonGradientColorLeft:
                                      FlutterFlowTheme.of(context)
                                          .bGPopupGradientTop,
                                  buttonBorderColor:
                                      FlutterFlowTheme.of(context)
                                          .strokeButtonSecondary,
                                  buttonGradientColorRight:
                                      FlutterFlowTheme.of(context)
                                          .bGPopupGradientBottom,
                                  containerBorderColor:
                                      FlutterFlowTheme.of(context)
                                          .strokePrimary,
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
          ),
        ],
      ),
    );
  }
}
