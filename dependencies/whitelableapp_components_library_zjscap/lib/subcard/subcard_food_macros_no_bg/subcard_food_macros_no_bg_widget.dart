import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'subcard_food_macros_no_bg_model.dart';
export 'subcard_food_macros_no_bg_model.dart';

class SubcardFoodMacrosNoBgWidget extends StatefulWidget {
  const SubcardFoodMacrosNoBgWidget({
    super.key,
    String? statValue1,
    String? statValue2,
    String? statValue3,
    double? statValue1FontSize,
    double? statValue2FontSize,
    double? statValue3labelFontSize,
    String? labelText1,
    String? labelText2,
    String? labelText3,
  })  : this.statValue1 = statValue1 ?? 'Calories',
        this.statValue2 = statValue2 ?? '0glycemic',
        this.statValue3 = statValue3 ?? 'averagePortion',
        this.statValue1FontSize = statValue1FontSize ?? 24.0,
        this.statValue2FontSize = statValue2FontSize ?? 24.0,
        this.statValue3labelFontSize = statValue3labelFontSize ?? 24.0,
        this.labelText1 = labelText1 ?? 'Calories',
        this.labelText2 = labelText2 ?? 'Glycemic',
        this.labelText3 = labelText3 ?? 'Avg Portion';

  final String statValue1;
  final String statValue2;
  final String statValue3;
  final double statValue1FontSize;
  final double statValue2FontSize;
  final double statValue3labelFontSize;
  final String labelText1;
  final String labelText2;
  final String labelText3;

  @override
  State<SubcardFoodMacrosNoBgWidget> createState() =>
      _SubcardFoodMacrosNoBgWidgetState();
}

class _SubcardFoodMacrosNoBgWidgetState
    extends State<SubcardFoodMacrosNoBgWidget> {
  late SubcardFoodMacrosNoBgModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SubcardFoodMacrosNoBgModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 5.0),
              child: Text(
                valueOrDefault<String>(
                  widget!.statValue1,
                  '0',
                ),
                style: FlutterFlowTheme.of(context).labelMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: FlutterFlowTheme.of(context).textPrimary,
                      fontSize: valueOrDefault<double>(
                        widget!.statValue1FontSize,
                        24.0,
                      ),
                      letterSpacing: 0.0,
                    ),
              ),
            ),
            Text(
              valueOrDefault<String>(
                widget!.labelText1,
                'Calories',
              ),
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
        SizedBox(
          height: 48.0,
          child: VerticalDivider(
            thickness: 1.0,
            color: FlutterFlowTheme.of(context).strokeSecondary,
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 5.0),
              child: Text(
                valueOrDefault<String>(
                  widget!.statValue2,
                  '0',
                ),
                style: FlutterFlowTheme.of(context).labelMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: FlutterFlowTheme.of(context).textPrimary,
                      fontSize: valueOrDefault<double>(
                        widget!.statValue2FontSize,
                        24.0,
                      ),
                      letterSpacing: 0.0,
                    ),
              ),
            ),
            Text(
              valueOrDefault<String>(
                widget!.labelText2,
                'Glycemic',
              ),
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
        SizedBox(
          height: 48.0,
          child: VerticalDivider(
            thickness: 1.0,
            color: FlutterFlowTheme.of(context).strokeSecondary,
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 5.0),
              child: Text(
                valueOrDefault<String>(
                  widget!.statValue3,
                  '0',
                ),
                style: FlutterFlowTheme.of(context).labelMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: FlutterFlowTheme.of(context).textPrimary,
                      fontSize: valueOrDefault<double>(
                        widget!.statValue3labelFontSize,
                        24.0,
                      ),
                      letterSpacing: 0.0,
                    ),
              ),
            ),
            Text(
              valueOrDefault<String>(
                widget!.labelText3,
                'Avg Portion',
              ),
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
      ],
    );
  }
}
