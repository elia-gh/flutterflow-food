import '/badges/circle_badge_percentage/circle_badge_percentage_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'small_food_card_model.dart';
export 'small_food_card_model.dart';

class SmallFoodCardWidget extends StatefulWidget {
  const SmallFoodCardWidget({
    super.key,
    required this.cardLabel,
    this.cardImage,
    this.percentageValue,
    this.description,
    this.onCardTapAction,
    bool? showIcon,
    this.containerRadius,
    this.containerBG,
    bool? showDivider,
    this.containerHeight,
    this.containerBG2,
  })  : this.showIcon = showIcon ?? true,
        this.showDivider = showDivider ?? true;

  final String? cardLabel;
  final String? cardImage;
  final double? percentageValue;
  final String? description;
  final Future Function()? onCardTapAction;
  final bool showIcon;
  final double? containerRadius;
  final Color? containerBG;
  final bool showDivider;
  final double? containerHeight;
  final Color? containerBG2;

  @override
  State<SmallFoodCardWidget> createState() => _SmallFoodCardWidgetState();
}

class _SmallFoodCardWidgetState extends State<SmallFoodCardWidget> {
  late SmallFoodCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SmallFoodCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        await widget.onCardTapAction?.call();
      },
      child: Container(
        height: widget!.containerHeight,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              valueOrDefault<Color>(
                widget!.containerBG,
                Colors.transparent,
              ),
              valueOrDefault<Color>(
                widget!.containerBG2,
                Colors.transparent,
              )
            ],
            stops: [0.0, 1.0],
            begin: AlignmentDirectional(-1.0, 0.0),
            end: AlignmentDirectional(1.0, 0),
          ),
          borderRadius: BorderRadius.circular(valueOrDefault<double>(
            widget!.containerRadius,
            12.0,
          )),
          border: Border.all(
            color: Colors.transparent,
            width: 1.0,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(8.0, 8.0, 8.0, 8.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: Image.network(
                      widget!.cardImage!,
                      width: 44.0,
                      height: 44.0,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Expanded(
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                valueOrDefault<String>(
                                  widget!.cardLabel,
                                  '[card_label]',
                                ),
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
                              if (widget!.description != null &&
                                  widget!.description != '')
                                Text(
                                  valueOrDefault<String>(
                                    widget!.description,
                                    'No description',
                                  ),
                                  maxLines: 1,
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        package:
                                            'whitelableapp_components_library_zjscap',
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        fontSize: 12.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                            ].divide(SizedBox(height: 2.0)),
                          ),
                        ),

                        // check to show progressbar or check icon
                        if (widget!.showIcon == true)
                          Builder(
                            builder: (context) {
                              if (widget!.percentageValue! > 0.0) {
                                return wrapWithModel(
                                  model: _model.circleBadgePercentageModel,
                                  updateCallback: () => safeSetState(() {}),
                                  child: CircleBadgePercentageWidget(
                                    progress: valueOrDefault<double>(
                                      widget!.percentageValue,
                                      0.0,
                                    ),
                                    value: '',
                                    type: 'small',
                                    showLabel: true,
                                  ),
                                );
                              } else {
                                return ClipOval(
                                  child: Container(
                                    width: 20.0,
                                    height: 20.0,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          FlutterFlowTheme.of(context)
                                              .iconSecondary,
                                          FlutterFlowTheme.of(context).icon
                                        ],
                                        stops: [0.0, 0.5],
                                        begin:
                                            AlignmentDirectional(-0.34, -1.0),
                                        end: AlignmentDirectional(0.34, 1.0),
                                      ),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.check_sharp,
                                      color: Colors.white,
                                      size: 12.0,
                                    ),
                                  ),
                                );
                              }
                            },
                          ),
                      ].divide(SizedBox(width: 8.0)),
                    ),
                  ),
                ].divide(SizedBox(width: 12.0)).addToEnd(SizedBox(width: 12.0)),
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
      ),
    );
  }
}
