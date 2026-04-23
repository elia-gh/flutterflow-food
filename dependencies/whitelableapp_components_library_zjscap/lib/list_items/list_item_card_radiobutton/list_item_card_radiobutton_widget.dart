import '/badges/simple_badge_gradient/simple_badge_gradient_widget.dart';
import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'list_item_card_radiobutton_model.dart';
export 'list_item_card_radiobutton_model.dart';

class ListItemCardRadiobuttonWidget extends StatefulWidget {
  const ListItemCardRadiobuttonWidget({
    super.key,
    this.containerBg,
    this.containerRadius,
    this.containerBorderColor,
    this.cardColor1,
    this.cardColor2,
    this.cardRadius,
    this.innerPadding,
    this.cardBorderColor,
    this.contentPadding,
    this.mainText,
    this.mainTextSize,
    this.mainTextColor,
    this.subtext,
    this.subtextSize,
    this.subtextColor,
    this.radioButtonColor,
    this.radioButtonColorInactive,
    this.iconDiameter,
    this.icon,
    bool? isActive,
    bool? hasBadge,
    this.badgeText,
    this.badgeColor1,
    this.badgeColor2,
  })  : this.isActive = isActive ?? false,
        this.hasBadge = hasBadge ?? false;

  final Color? containerBg;
  final double? containerRadius;
  final Color? containerBorderColor;
  final Color? cardColor1;
  final Color? cardColor2;
  final double? cardRadius;
  final double? innerPadding;
  final Color? cardBorderColor;
  final double? contentPadding;
  final String? mainText;
  final double? mainTextSize;
  final Color? mainTextColor;
  final String? subtext;
  final double? subtextSize;
  final Color? subtextColor;
  final Color? radioButtonColor;
  final Color? radioButtonColorInactive;
  final double? iconDiameter;
  final Widget? icon;
  final bool isActive;
  final bool hasBadge;
  final String? badgeText;
  final Color? badgeColor1;
  final Color? badgeColor2;

  @override
  State<ListItemCardRadiobuttonWidget> createState() =>
      _ListItemCardRadiobuttonWidgetState();
}

class _ListItemCardRadiobuttonWidgetState
    extends State<ListItemCardRadiobuttonWidget> {
  late ListItemCardRadiobuttonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListItemCardRadiobuttonModel());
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
        color: valueOrDefault<Color>(
          widget!.containerBg,
          FlutterFlowTheme.of(context).bGSubcardPrimary,
        ),
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.containerRadius,
          18.0,
        )),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.containerBorderColor,
            FlutterFlowTheme.of(context).strokePrimary,
          ),
          width: 2.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(valueOrDefault<double>(
          widget!.innerPadding,
          8.0,
        )),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                valueOrDefault<Color>(
                  widget!.cardColor1,
                  FlutterFlowTheme.of(context).bGCardPrimary1,
                ),
                valueOrDefault<Color>(
                  widget!.cardColor2,
                  FlutterFlowTheme.of(context).bGCardPrimary2,
                )
              ],
              stops: [0.0, 1.0],
              begin: AlignmentDirectional(-1.0, 0.0),
              end: AlignmentDirectional(1.0, 0),
            ),
            borderRadius: BorderRadius.circular(valueOrDefault<double>(
              widget!.cardRadius,
              12.0,
            )),
            border: Border.all(
              color: valueOrDefault<Color>(
                widget!.cardBorderColor,
                FlutterFlowTheme.of(context).strokePrimary,
              ),
              width: 2.0,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(valueOrDefault<double>(
              widget!.contentPadding,
              16.0,
            )),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    wrapWithModel(
                      model: _model.iconButtonModel,
                      updateCallback: () => safeSetState(() {}),
                      child: IconButtonWidget(
                        buttonDiameter: valueOrDefault<double>(
                          widget!.iconDiameter,
                          28.0,
                        ),
                        borderColor:
                            FlutterFlowTheme.of(context).strokeButtonSecondary,
                        innerPadding: 1.0,
                        isGradient: false,
                        buttonIcon: widget!.icon,
                        gradientColor1:
                            FlutterFlowTheme.of(context).cardGradient1,
                        gradientColor2:
                            FlutterFlowTheme.of(context).cardGradient2,
                        isDisabled: false,
                        onTapAction: () async {},
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Text(
                              valueOrDefault<String>(
                                widget!.mainText,
                                'Title',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: valueOrDefault<Color>(
                                      widget!.mainTextColor,
                                      FlutterFlowTheme.of(context).primaryText,
                                    ),
                                    fontSize: valueOrDefault<double>(
                                      widget!.mainTextSize,
                                      16.0,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                            ),
                            if (widget!.hasBadge)
                              wrapWithModel(
                                model: _model.simpleBadgeGradientModel,
                                updateCallback: () => safeSetState(() {}),
                                child: SimpleBadgeGradientWidget(
                                  bgcolor1: valueOrDefault<Color>(
                                    widget!.badgeColor1,
                                    FlutterFlowTheme.of(context).bGCardPrimary1,
                                  ),
                                  fontcolor:
                                      FlutterFlowTheme.of(context).textPrimary,
                                  fontsize: 12.0,
                                  xPadding: 8.0,
                                  yPadding: 2.0,
                                  label: valueOrDefault<String>(
                                    widget!.badgeText,
                                    'Coming Soon',
                                  ),
                                  showIcon: false,
                                  bgcolor2: valueOrDefault<Color>(
                                    widget!.badgeColor2,
                                    FlutterFlowTheme.of(context).bGCardPrimary2,
                                  ),
                                ),
                              ),
                          ].divide(SizedBox(width: 8.0)),
                        ),
                        Text(
                          valueOrDefault<String>(
                            widget!.subtext,
                            'Subtext',
                          ),
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color: valueOrDefault<Color>(
                                  widget!.subtextColor,
                                  FlutterFlowTheme.of(context).secondaryText,
                                ),
                                fontSize: valueOrDefault<double>(
                                  widget!.subtextSize,
                                  14.0,
                                ),
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.normal,
                              ),
                        ),
                      ].divide(SizedBox(height: 1.0)),
                    ),
                  ].divide(SizedBox(width: 12.0)),
                ),
                Builder(
                  builder: (context) {
                    if (widget!.isActive) {
                      return Container(
                        width: 20.0,
                        height: 20.0,
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: FlutterFlowTheme.of(context).buttonPrimary1,
                            width: 1.0,
                          ),
                        ),
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Padding(
                          padding: EdgeInsets.all(1.0),
                          child: Container(
                            width: 12.0,
                            height: 12.0,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  FlutterFlowTheme.of(context).buttonPrimary1,
                                  FlutterFlowTheme.of(context).buttonPrimary2
                                ],
                                stops: [0.0, 1.0],
                                begin: AlignmentDirectional(0.0, -1.0),
                                end: AlignmentDirectional(0, 1.0),
                              ),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      );
                    } else {
                      return Container(
                        width: 20.0,
                        height: 20.0,
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: FlutterFlowTheme.of(context).checkboxStroke,
                            width: 1.0,
                          ),
                        ),
                        alignment: AlignmentDirectional(0.0, 0.0),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
