import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'food_search_result_card_model.dart';
export 'food_search_result_card_model.dart';

class FoodSearchResultCardWidget extends StatefulWidget {
  const FoodSearchResultCardWidget({
    super.key,
    required this.itemName,
    this.foodStatus,
    this.progressValue,
    this.onCardTapAction,
    double? itemNameSize,
    Color? itemNameColor,
    this.showDivider,
  })  : this.itemNameSize = itemNameSize ?? 14.0,
        this.itemNameColor = itemNameColor ?? const Color(0xFF182248);

  final String? itemName;
  final String? foodStatus;
  final double? progressValue;
  final Future Function()? onCardTapAction;
  final double itemNameSize;
  final Color itemNameColor;
  final bool? showDivider;

  @override
  State<FoodSearchResultCardWidget> createState() =>
      _FoodSearchResultCardWidgetState();
}

class _FoodSearchResultCardWidgetState
    extends State<FoodSearchResultCardWidget> {
  late FoodSearchResultCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodSearchResultCardModel());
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
      children: [
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    valueOrDefault<String>(
                      widget!.itemName,
                      '--',
                    ),
                    style: FlutterFlowTheme.of(context).bodyLarge.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: FlutterFlowTheme.of(context).textPrimary,
                          fontSize: 14.0,
                          letterSpacing: 0.0,
                          lineHeight: 1.5,
                        ),
                  ),
                ].divide(SizedBox(width: 4.0)),
              ),
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  LinearPercentIndicator(
                    percent: widget!.progressValue!,
                    width: MediaQuery.sizeOf(context).width * 0.7,
                    lineHeight: 20.0,
                    animation: true,
                    animateFromLastPercent: true,
                    progressColor: valueOrDefault<Color>(
                      () {
                        if (widget!.foodStatus == 'Excellent') {
                          return FlutterFlowTheme.of(context).badgeGreen;
                        } else if ((widget!.foodStatus == 'Sometimes') ||
                            (widget!.foodStatus == 'Poor')) {
                          return FlutterFlowTheme.of(context).warningText;
                        } else if (widget!.foodStatus == 'Avoid') {
                          return FlutterFlowTheme.of(context).errorText;
                        } else if (widget!.foodStatus == 'Insight') {
                          return FlutterFlowTheme.of(context).infoSecondary;
                        } else {
                          return FlutterFlowTheme.of(context).badgeGreen;
                        }
                      }(),
                      FlutterFlowTheme.of(context).badgeGreen,
                    ),
                    backgroundColor: () {
                      if (widget!.foodStatus == 'Excellent') {
                        return FlutterFlowTheme.of(context).green350;
                      } else if (widget!.foodStatus == 'Sometimes') {
                        return FlutterFlowTheme.of(context).orange350;
                      } else if (widget!.foodStatus == 'Avoid') {
                        return FlutterFlowTheme.of(context).red350;
                      } else {
                        return FlutterFlowTheme.of(context)
                            .progressBarNotActive;
                      }
                    }(),
                    center: Text(
                      widget!.foodStatus!,
                      textAlign: TextAlign.start,
                      style: FlutterFlowTheme.of(context).titleSmall.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: FlutterFlowTheme.of(context).grayWhite,
                            fontSize: 12.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.normal,
                          ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    barRadius: Radius.circular(20.0),
                    padding: EdgeInsets.zero,
                  ),
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      await widget.onCardTapAction?.call();
                    },
                    child: Container(
                      decoration: BoxDecoration(),
                      child: Icon(
                        Icons.add_rounded,
                        color: FlutterFlowTheme.of(context).iconSecondary,
                        size: 20.0,
                      ),
                    ),
                  ),
                ].divide(SizedBox(width: 12.0)),
              ),
              Divider(
                thickness: 1.0,
                color: FlutterFlowTheme.of(context).strokeSecondary,
              ),
            ].divide(SizedBox(height: 8.0)),
          ),
        ),
      ].divide(SizedBox(width: 14.0)),
    );
  }
}
