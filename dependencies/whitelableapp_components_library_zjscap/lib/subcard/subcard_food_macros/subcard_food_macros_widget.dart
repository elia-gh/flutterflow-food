import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'subcard_food_macros_model.dart';
export 'subcard_food_macros_model.dart';

class SubcardFoodMacrosWidget extends StatefulWidget {
  const SubcardFoodMacrosWidget({
    super.key,
    String? calories,
    String? glycemic,
    String? averagePortion,
    double? bottomLeftRadius,
    double? bottomRightRadius,
    double? topLeftRadius,
    double? topRightRadius,
    required this.containerHeight,
    double? labelFontSizeCalories,
    double? labelFontSizeGlycemic,
    double? labelFontSizeAvgPortion,
  })  : this.calories = calories ?? '0',
        this.glycemic = glycemic ?? '0',
        this.averagePortion = averagePortion ?? '0',
        this.bottomLeftRadius = bottomLeftRadius ?? 16.0,
        this.bottomRightRadius = bottomRightRadius ?? 16.0,
        this.topLeftRadius = topLeftRadius ?? 16.0,
        this.topRightRadius = topRightRadius ?? 16.0,
        this.labelFontSizeCalories = labelFontSizeCalories ?? 24.0,
        this.labelFontSizeGlycemic = labelFontSizeGlycemic ?? 24.0,
        this.labelFontSizeAvgPortion = labelFontSizeAvgPortion ?? 24.0;

  final String calories;
  final String glycemic;
  final String averagePortion;
  final double bottomLeftRadius;
  final double bottomRightRadius;
  final double topLeftRadius;
  final double topRightRadius;
  final double? containerHeight;
  final double labelFontSizeCalories;
  final double labelFontSizeGlycemic;
  final double labelFontSizeAvgPortion;

  @override
  State<SubcardFoodMacrosWidget> createState() =>
      _SubcardFoodMacrosWidgetState();
}

class _SubcardFoodMacrosWidgetState extends State<SubcardFoodMacrosWidget> {
  late SubcardFoodMacrosModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SubcardFoodMacrosModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width * 3.43,
      height: valueOrDefault<double>(
        widget!.containerHeight,
        76.0,
      ),
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).bGCardSubcard1,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(valueOrDefault<double>(
            widget!.topLeftRadius,
            0.0,
          )),
          topRight: Radius.circular(valueOrDefault<double>(
            widget!.bottomRightRadius,
            0.0,
          )),
          bottomLeft: Radius.circular(valueOrDefault<double>(
            widget!.bottomLeftRadius,
            16.0,
          )),
          bottomRight: Radius.circular(valueOrDefault<double>(
            widget!.bottomRightRadius,
            16.0,
          )),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: MediaQuery.sizeOf(context).width * 0.333,
                height: double.infinity,
                decoration: BoxDecoration(),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 5.0),
                      child: Text(
                        valueOrDefault<String>(
                          widget!.calories,
                          '0',
                        ),
                        style: FlutterFlowTheme.of(context)
                            .labelMedium
                            .override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: FlutterFlowTheme.of(context).textPrimary,
                              fontSize: valueOrDefault<double>(
                                widget!.labelFontSizeCalories,
                                24.0,
                              ),
                              letterSpacing: 0.0,
                            ),
                      ),
                    ),
                    Text(
                      'Calories',
                      style: FlutterFlowTheme.of(context).labelMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: FlutterFlowTheme.of(context).secondaryText,
                            fontSize: 12.0,
                            letterSpacing: 0.0,
                          ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 100.0,
              child: VerticalDivider(
                thickness: 1.0,
                color: Color(0xFFC5D6E1),
              ),
            ),
            Expanded(
              child: Container(
                width: MediaQuery.sizeOf(context).width * 0.333,
                height: double.infinity,
                decoration: BoxDecoration(),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 5.0),
                      child: Text(
                        valueOrDefault<String>(
                          widget!.glycemic,
                          '0',
                        ),
                        style: FlutterFlowTheme.of(context)
                            .labelMedium
                            .override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: FlutterFlowTheme.of(context).textPrimary,
                              fontSize: valueOrDefault<double>(
                                widget!.labelFontSizeGlycemic,
                                24.0,
                              ),
                              letterSpacing: 0.0,
                            ),
                      ),
                    ),
                    Text(
                      'Glycemic',
                      style: FlutterFlowTheme.of(context).labelMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: FlutterFlowTheme.of(context).secondaryText,
                            fontSize: 12.0,
                            letterSpacing: 0.0,
                          ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 100.0,
              child: VerticalDivider(
                thickness: 1.0,
                color: Color(0xFFC5D6E1),
              ),
            ),
            Expanded(
              child: Container(
                width: MediaQuery.sizeOf(context).width * 0.333,
                height: double.infinity,
                decoration: BoxDecoration(),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 5.0),
                      child: Text(
                        valueOrDefault<String>(
                          widget!.averagePortion,
                          '0',
                        ),
                        style: FlutterFlowTheme.of(context)
                            .labelMedium
                            .override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: FlutterFlowTheme.of(context).textPrimary,
                              fontSize: valueOrDefault<double>(
                                widget!.labelFontSizeAvgPortion,
                                24.0,
                              ),
                              letterSpacing: 0.0,
                            ),
                      ),
                    ),
                    Text(
                      'Avg Portion',
                      style: FlutterFlowTheme.of(context).labelMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: FlutterFlowTheme.of(context).secondaryText,
                            fontSize: 12.0,
                            letterSpacing: 0.0,
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
