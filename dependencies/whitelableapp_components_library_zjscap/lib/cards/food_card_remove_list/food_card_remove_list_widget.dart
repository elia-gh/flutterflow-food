import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'food_card_remove_list_model.dart';
export 'food_card_remove_list_model.dart';

class FoodCardRemoveListWidget extends StatefulWidget {
  const FoodCardRemoveListWidget({
    super.key,
    double? imageSize,
    double? imageRadius,
    this.image,
    required this.itemName,
    this.foodStatus,
    this.progressValue,
    this.onCardTapAction,
    this.rightIcon,
    double? itemNameSize,
    Color? itemNameColor,
  })  : this.imageSize = imageSize ?? 64.0,
        this.imageRadius = imageRadius ?? 6.0,
        this.itemNameSize = itemNameSize ?? 14.0,
        this.itemNameColor = itemNameColor ?? const Color(0xFF182248);

  final double imageSize;
  final double imageRadius;
  final String? image;
  final String? itemName;
  final String? foodStatus;
  final double? progressValue;
  final Future Function()? onCardTapAction;

  /// remove icon
  final Widget? rightIcon;

  final double itemNameSize;
  final Color itemNameColor;

  @override
  State<FoodCardRemoveListWidget> createState() =>
      _FoodCardRemoveListWidgetState();
}

class _FoodCardRemoveListWidgetState extends State<FoodCardRemoveListWidget> {
  late FoodCardRemoveListModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodCardRemoveListModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(6.0),
                child: Container(
                  width: widget!.imageSize,
                  height: widget!.imageSize,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).strokeWhite,
                    borderRadius: BorderRadius.circular(6.0),
                    border: Border.all(
                      color: FlutterFlowTheme.of(context).strokeWhite,
                      width: 1.0,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(valueOrDefault<double>(
                      widget!.imageRadius / 2,
                      0.0,
                    )),
                    child: Image.network(
                      widget!.image!,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            valueOrDefault<String>(
                              widget!.itemName,
                              '--',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: valueOrDefault<Color>(
                                    widget!.itemNameColor,
                                    FlutterFlowTheme.of(context).textPrimary,
                                  ),
                                  fontSize: valueOrDefault<double>(
                                    widget!.itemNameSize,
                                    14.0,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  lineHeight: 1.5,
                                ),
                          ),
                        ),
                      ].divide(SizedBox(width: 4.0)),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        LinearPercentIndicator(
                          percent: widget!.progressValue!,
                          width: MediaQuery.sizeOf(context).width * 0.5,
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
                                return FlutterFlowTheme.of(context)
                                    .infoSecondary;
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
                            style: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: Colors.white,
                                  fontSize: 14.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.normal,
                                ),
                          ),
                          barRadius: Radius.circular(20.0),
                          padding: EdgeInsets.zero,
                        ),
                      ].divide(SizedBox(width: 9.0)),
                    ),
                  ].divide(SizedBox(height: 6.0)),
                ),
              ),
            ].divide(SizedBox(width: 14.0)),
          ),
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
            height: 64.0,
            decoration: BoxDecoration(),
            alignment: AlignmentDirectional(0.0, -1.0),
            child: widget!.rightIcon!,
          ),
        ),
      ].divide(SizedBox(width: 12.0)),
    );
  }
}
