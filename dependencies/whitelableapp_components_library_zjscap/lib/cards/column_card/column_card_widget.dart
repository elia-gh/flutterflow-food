import '/badges/card_status_badge/card_status_badge_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'column_card_model.dart';
export 'column_card_model.dart';

class ColumnCardWidget extends StatefulWidget {
  const ColumnCardWidget({
    super.key,
    required this.itemName,
    required this.status,
    this.percentageValue,
    this.duration,
    this.onFavouriteTapAction,
    this.onCardTapAction,
    bool? isFavourite,
    this.xPadding,
    this.yPadding,
    this.subLabel,
    this.imageheight,
    bool? showBadge,
    this.imageurl,
    bool? showDurationRow,
  })  : this.isFavourite = isFavourite ?? false,
        this.showBadge = showBadge ?? false,
        this.showDurationRow = showDurationRow ?? false;

  final String? itemName;
  final String? status;
  final double? percentageValue;
  final int? duration;
  final Future Function()? onFavouriteTapAction;
  final Future Function()? onCardTapAction;
  final bool isFavourite;
  final double? xPadding;
  final double? yPadding;
  final String? subLabel;
  final double? imageheight;
  final bool showBadge;
  final String? imageurl;
  final bool showDurationRow;

  @override
  State<ColumnCardWidget> createState() => _ColumnCardWidgetState();
}

class _ColumnCardWidgetState extends State<ColumnCardWidget> {
  late ColumnCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ColumnCardModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.isFavourite = widget!.isFavourite;
      safeSetState(() {});
    });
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
        constraints: BoxConstraints(
          maxWidth: 169.0,
        ),
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).cardBg,
          boxShadow: [
            BoxShadow(
              blurRadius: 14.0,
              color: Color(0x1C0C3805),
              offset: Offset(
                0.0,
                10.0,
              ),
            )
          ],
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: Color(0x80FFFFFF),
            width: 2.0,
          ),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
              valueOrDefault<double>(
                widget!.xPadding,
                9.0,
              ),
              valueOrDefault<double>(
                widget!.yPadding,
                9.0,
              ),
              valueOrDefault<double>(
                widget!.xPadding,
                9.0,
              ),
              valueOrDefault<double>(
                widget!.yPadding,
                9.0,
              )),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 151.0,
                height: valueOrDefault<double>(
                  widget!.imageheight,
                  151.0,
                ),
                decoration: BoxDecoration(),
                child: Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        borderRadius: BorderRadius.circular(11.0),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(1.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(11.0),
                          child: Image.network(
                            widget!.imageurl!,
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    if (widget!.showBadge == true)
                      Align(
                        alignment: AlignmentDirectional(1.0, -1.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 8.0, 8.0, 0.0),
                          child: wrapWithModel(
                            model: _model.cardStatusBadgeModel,
                            updateCallback: () => safeSetState(() {}),
                            child: CardStatusBadgeWidget(
                              status: widget!.status!,
                              percentageValue: valueOrDefault<double>(
                                widget!.percentageValue,
                                100.0,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          valueOrDefault<String>(
                            widget!.itemName,
                            '--',
                          ).maybeHandleOverflow(
                            maxChars: 13,
                            replacement: '…',
                          ),
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color: FlutterFlowTheme.of(context).textPrimary,
                                fontSize: 16.0,
                                letterSpacing: 0.0,
                              ),
                        ),
                      ),
                      InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          _model.isFavourite = !_model.isFavourite;
                          safeSetState(() {});
                          await widget.onFavouriteTapAction?.call();
                        },
                        child: Icon(
                          Icons.favorite,
                          color: valueOrDefault<Color>(
                            _model.isFavourite
                                ? FlutterFlowTheme.of(context).progressAvoid
                                : FlutterFlowTheme.of(context).icon,
                            FlutterFlowTheme.of(context).icon,
                          ),
                          size: 16.0,
                        ),
                      ),
                    ],
                  ),
                  if (widget!.showDurationRow == true)
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 6.0, 0.0, 6.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Text(
                                '${valueOrDefault<String>(
                                  widget!.percentageValue?.toString(),
                                  '0',
                                )} Ingredients',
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
                                    ),
                              ),
                              SizedBox(
                                height: 11.0,
                                child: VerticalDivider(
                                  width: 1.0,
                                  thickness: 1.0,
                                  color: FlutterFlowTheme.of(context).gray300,
                                ),
                              ),
                            ].divide(SizedBox(width: 8.0)),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Icon(
                                Icons.access_time,
                                color:
                                    FlutterFlowTheme.of(context).iconSecondary,
                                size: 12.0,
                              ),
                              Text(
                                '${valueOrDefault<String>(
                                  widget!.duration?.toString(),
                                  '0',
                                )} min',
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
                                    ),
                              ),
                            ].divide(SizedBox(width: 4.0)),
                          ),
                        ].divide(SizedBox(width: 8.0)),
                      ),
                    ),
                  if (widget!.subLabel != null && widget!.subLabel != '')
                    Align(
                      alignment: AlignmentDirectional(-1.0, 0.0),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            0.0,
                            valueOrDefault<double>(
                              widget!.subLabel != null && widget!.subLabel != ''
                                  ? 6.0
                                  : 0.0,
                              0.0,
                            ),
                            0.0,
                            0.0),
                        child: Text(
                          valueOrDefault<String>(
                            widget!.subLabel,
                            '-',
                          ),
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                                fontSize: 12.0,
                                letterSpacing: 0.0,
                              ),
                        ),
                      ),
                    ),
                ],
              ),
            ].divide(SizedBox(height: 9.0)).addToEnd(SizedBox(height: 9.0)),
          ),
        ),
      ),
    );
  }
}
