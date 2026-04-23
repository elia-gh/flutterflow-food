import '/flutter_flow/flutter_flow_toggle_icon.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'nutrition_breakdown_list_model.dart';
export 'nutrition_breakdown_list_model.dart';

class NutritionBreakdownListWidget extends StatefulWidget {
  const NutritionBreakdownListWidget({
    super.key,
    this.nutrientCategory,
    this.nutrientCategoryAmount,
    required this.subcategory,
    bool? showDivider,
  }) : this.showDivider = showDivider ?? false;

  final String? nutrientCategory;
  final String? nutrientCategoryAmount;
  final List<dynamic>? subcategory;
  final bool showDivider;

  @override
  State<NutritionBreakdownListWidget> createState() =>
      _NutritionBreakdownListWidgetState();
}

class _NutritionBreakdownListWidgetState
    extends State<NutritionBreakdownListWidget> {
  late NutritionBreakdownListModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NutritionBreakdownListModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(12.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 5.0, 12.0, 0.0),
                  child: InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      _model.isOpen = !_model.isOpen;
                      safeSetState(() {});
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 4.0, 0.0, 0.0),
                              child: ToggleIcon(
                                onPressed: () async {
                                  safeSetState(
                                      () => _model.isOpen = !_model.isOpen);
                                },
                                value: _model.isOpen,
                                onIcon: FaIcon(
                                  FontAwesomeIcons.minus,
                                  color: FlutterFlowTheme.of(context)
                                      .iconSecondary,
                                  size: 16.0,
                                ),
                                offIcon: Icon(
                                  Icons.add,
                                  color: FlutterFlowTheme.of(context)
                                      .iconSecondary,
                                  size: 16.0,
                                ),
                              ),
                            ),
                            Text(
                              valueOrDefault<String>(
                                widget!.nutrientCategory,
                                'Category',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context)
                                        .textPrimary,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                            ),
                          ],
                        ),
                        Text(
                          widget!.nutrientCategoryAmount!,
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color: FlutterFlowTheme.of(context).textPrimary,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.normal,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_model.isOpen)
            Flexible(
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 16.0),
                child: Builder(
                  builder: (context) {
                    final nutrientSubCategoryList =
                        widget!.subcategory!.toList();

                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(nutrientSubCategoryList.length,
                          (nutrientSubCategoryListIndex) {
                        final nutrientSubCategoryListItem =
                            nutrientSubCategoryList[
                                nutrientSubCategoryListIndex];
                        return Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              40.0, 3.0, 12.0, 3.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  valueOrDefault<String>(
                                    functions.capitalizeFirstLetter(
                                        valueOrDefault<String>(
                                      getJsonField(
                                        nutrientSubCategoryListItem,
                                        r'''$.key''',
                                      )?.toString(),
                                      'Subcategory',
                                    )),
                                    'Subcategory',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        package:
                                            'whitelableapp_components_library_zjscap',
                                        color: FlutterFlowTheme.of(context)
                                            .textPrimary,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w300,
                                      ),
                                ),
                              ),
                              Text(
                                getJsonField(
                                  nutrientSubCategoryListItem,
                                  r'''$.value''',
                                ).toString(),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context)
                                          .textPrimary,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w300,
                                    ),
                              ),
                            ],
                          ),
                        );
                      }),
                    );
                  },
                ),
              ),
            ),
          if (widget!.showDivider)
            Divider(
              height: 1.0,
              thickness: 1.0,
              color: FlutterFlowTheme.of(context).dividerColor,
            ),
        ],
      ),
    );
  }
}
