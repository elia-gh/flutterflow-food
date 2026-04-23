import '/cards/food_list_item_cardv2/food_list_item_cardv2_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'food_daily_schedule_bottomsheet_model.dart';
export 'food_daily_schedule_bottomsheet_model.dart';

class FoodDailyScheduleBottomsheetWidget extends StatefulWidget {
  const FoodDailyScheduleBottomsheetWidget({
    super.key,
    this.description,
    this.label,
    this.cardLabelFontColor,
    this.subcardLabelFontColor,
    this.labelFontSize,
    this.sublabelFontSize,
    this.bgBorderColor,
    this.borderRadius,
    required this.dailyScheduleList,
    this.bgGradientColor1,
    this.bgGradientColor2,
    this.cardBgColor,
  });

  final String? description;
  final String? label;
  final Color? cardLabelFontColor;
  final Color? subcardLabelFontColor;
  final double? labelFontSize;
  final double? sublabelFontSize;
  final Color? bgBorderColor;
  final double? borderRadius;
  final List<dynamic>? dailyScheduleList;
  final Color? bgGradientColor1;
  final Color? bgGradientColor2;
  final Color? cardBgColor;

  @override
  State<FoodDailyScheduleBottomsheetWidget> createState() =>
      _FoodDailyScheduleBottomsheetWidgetState();
}

class _FoodDailyScheduleBottomsheetWidgetState
    extends State<FoodDailyScheduleBottomsheetWidget> {
  late FoodDailyScheduleBottomsheetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodDailyScheduleBottomsheetModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 8.0),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 64.0,
                height: 4.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).bGPopupGradientTop,
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          height: 430.0,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                blurRadius: 4.0,
                color: FlutterFlowTheme.of(context).dropShadowS2,
                offset: Offset(
                  2.0,
                  2.0,
                ),
              )
            ],
            gradient: LinearGradient(
              colors: [
                valueOrDefault<Color>(
                  widget!.bgGradientColor1,
                  FlutterFlowTheme.of(context).bGPopupGradientTop,
                ),
                valueOrDefault<Color>(
                  widget!.bgGradientColor2,
                  FlutterFlowTheme.of(context).bGPopupGradientBottom,
                )
              ],
              stops: [0.0, 1.0],
              begin: AlignmentDirectional(0.03, -1.0),
              end: AlignmentDirectional(-0.03, 1.0),
            ),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.0),
              topRight: Radius.circular(16.0),
            ),
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 24.0, 16.0, 24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          valueOrDefault<String>(
                            widget!.label,
                            'Food Daily Schedule',
                          ),
                          style: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color: FlutterFlowTheme.of(context).textPrimary,
                                fontSize: 20.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          child: Text(
                            valueOrDefault<String>(
                              widget!.description,
                              'It is important to know that when it comes to eating, the timing of your meals is key. Below are your optimal daily food rhythms based on your unique biology.',
                            ),
                            textAlign: TextAlign.justify,
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: FlutterFlowTheme.of(context)
                                      .textSecondary,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.normal,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ].divide(SizedBox(height: 4.0)),
                ),
                if (false)
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(),
                    child: Builder(
                      builder: (context) {
                        final dailyScheduleListRow =
                            widget!.dailyScheduleList!.toList();

                        return Column(
                          mainAxisSize: MainAxisSize.max,
                          children: List.generate(dailyScheduleListRow.length,
                              (dailyScheduleListRowIndex) {
                            final dailyScheduleListRowItem =
                                dailyScheduleListRow[dailyScheduleListRowIndex];
                            return FoodListItemCardv2Widget(
                              key: Key(
                                  'Keyxn1_${dailyScheduleListRowIndex}_of_${dailyScheduleListRow.length}'),
                              borderRadius: 12.0,
                              icon: Icon(
                                Icons.star_border,
                                color: FlutterFlowTheme.of(context).iconPrimary,
                                size: 14.0,
                              ),
                              label: getJsonField(
                                dailyScheduleListRowItem,
                                r'''$.label''',
                              ).toString(),
                              sublabel: getJsonField(
                                dailyScheduleListRowItem,
                                r'''$.sublabel''',
                              ).toString(),
                              labelcolor: valueOrDefault<Color>(
                                widget!.cardLabelFontColor,
                                FlutterFlowTheme.of(context).textPrimary,
                              ),
                              sublabelcolor: valueOrDefault<Color>(
                                widget!.subcardLabelFontColor,
                                FlutterFlowTheme.of(context).textSecondary,
                              ),
                              containerbgcolor: valueOrDefault<Color>(
                                widget!.cardBgColor,
                                FlutterFlowTheme.of(context).bGCardPrimary1,
                              ),
                              containerbordercolor: valueOrDefault<Color>(
                                widget!.bgBorderColor,
                                FlutterFlowTheme.of(context).strokePrimary,
                              ),
                              isHideIcon: false,
                              labelFontSize: 16.0,
                              subLabelFontSize: 14.0,
                              iconDiameter: 34.0,
                            );
                          }).divide(SizedBox(height: 10.0)),
                        );
                      },
                    ),
                  ),
                Container(
                  width: double.infinity,
                  height: 251.7,
                  decoration: BoxDecoration(),
                  child: Builder(
                    builder: (context) {
                      final dailyScheduleListRowTest =
                          widget!.dailyScheduleList!.toList();

                      return ListView.separated(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        itemCount: dailyScheduleListRowTest.length,
                        separatorBuilder: (_, __) => SizedBox(height: 10.0),
                        itemBuilder: (context, dailyScheduleListRowTestIndex) {
                          final dailyScheduleListRowTestItem =
                              dailyScheduleListRowTest[
                                  dailyScheduleListRowTestIndex];
                          return FoodListItemCardv2Widget(
                            key: Key(
                                'Keydz7_${dailyScheduleListRowTestIndex}_of_${dailyScheduleListRowTest.length}'),
                            borderRadius: 12.0,
                            icon: Icon(
                              Icons.star_border,
                              color: FlutterFlowTheme.of(context).iconPrimary,
                              size: 14.0,
                            ),
                            label: getJsonField(
                              dailyScheduleListRowTestItem,
                              r'''$.label''',
                            ).toString(),
                            sublabel: getJsonField(
                              dailyScheduleListRowTestItem,
                              r'''$.sublabel''',
                            ).toString(),
                            labelcolor: valueOrDefault<Color>(
                              widget!.cardLabelFontColor,
                              FlutterFlowTheme.of(context).textPrimary,
                            ),
                            sublabelcolor: valueOrDefault<Color>(
                              widget!.subcardLabelFontColor,
                              FlutterFlowTheme.of(context).textSecondary,
                            ),
                            containerbgcolor: valueOrDefault<Color>(
                              widget!.cardBgColor,
                              FlutterFlowTheme.of(context).bGCardPrimary1,
                            ),
                            containerbordercolor: valueOrDefault<Color>(
                              widget!.bgBorderColor,
                              FlutterFlowTheme.of(context).strokePrimary,
                            ),
                            isHideIcon: false,
                            labelFontSize: 16.0,
                            subLabelFontSize: 14.0,
                            iconDiameter: 34.0,
                          );
                        },
                      );
                    },
                  ),
                ),
              ].divide(SizedBox(height: 32.0)),
            ),
          ),
        ),
      ],
    );
  }
}
