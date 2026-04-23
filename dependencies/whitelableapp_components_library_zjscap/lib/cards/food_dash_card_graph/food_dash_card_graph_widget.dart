import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'food_dash_card_graph_model.dart';
export 'food_dash_card_graph_model.dart';

class FoodDashCardGraphWidget extends StatefulWidget {
  const FoodDashCardGraphWidget({
    super.key,
    this.title,
    this.percentage,
    this.image,
    this.itemSpacing,
    this.status,
    this.icon,
  });

  final String? title;
  final String? percentage;
  final String? image;
  final double? itemSpacing;
  final String? status;
  final Widget? icon;

  @override
  State<FoodDashCardGraphWidget> createState() =>
      _FoodDashCardGraphWidgetState();
}

class _FoodDashCardGraphWidgetState extends State<FoodDashCardGraphWidget> {
  late FoodDashCardGraphModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodDashCardGraphModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width * 1.0,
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
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                wrapWithModel(
                  model: _model.iconButtonModel,
                  updateCallback: () => safeSetState(() {}),
                  child: IconButtonWidget(
                    buttonDiameter: 40.0,
                    borderColor: Color(0x19FFFFFF),
                    isGradient: true,
                    buttonIcon: widget!.icon,
                    gradientColor1:
                        FlutterFlowTheme.of(context).bGPopupGradientTop,
                    gradientColor2:
                        FlutterFlowTheme.of(context).bGPopupGradientBottom,
                    isDisabled: false,
                    onTapAction: () async {},
                  ),
                ),
                Expanded(
                  child: Text(
                    valueOrDefault<String>(
                      widget!.title,
                      '[title]',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          fontSize: 16.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.normal,
                          lineHeight: 1.5,
                        ),
                  ),
                ),
              ].divide(SizedBox(width: 8.0)),
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        valueOrDefault<String>(
                          widget!.percentage,
                          '90',
                        ),
                        style: FlutterFlowTheme.of(context)
                            .labelMedium
                            .override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: FlutterFlowTheme.of(context).textPrimary,
                              fontSize: 32.0,
                              letterSpacing: 0.0,
                            ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '%',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.normal,
                                ),
                          ),
                          Opacity(
                            opacity: 0.6,
                            child: Text(
                              'Goals complete',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ].divide(SizedBox(width: 8.0)),
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(0.0),
                  child: Image.asset(
                    Theme.of(context).brightness == Brightness.dark
                        ? 'packages/whitelableapp_components_library_zjscap/assets/images/Small_Stat_Dark.png'
                        : 'packages/whitelableapp_components_library_zjscap/assets/images/Small_Stat.png',
                    width: MediaQuery.sizeOf(context).width * 0.2,
                    height: 41.0,
                    fit: BoxFit.fill,
                    alignment: Alignment(1.0, 1.0),
                  ),
                ),
              ].divide(SizedBox(width: 8.0)),
            ),
          ].divide(SizedBox(
              height: valueOrDefault<double>(
            widget!.itemSpacing,
            12.0,
          ))),
        ),
      ),
    );
  }
}
