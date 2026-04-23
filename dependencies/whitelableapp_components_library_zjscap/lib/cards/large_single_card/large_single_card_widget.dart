import '/badges/card_status_badge/card_status_badge_widget.dart';
import '/buttons/link_button_with_icon/primary_link_button_dynamic/primary_link_button_dynamic_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'large_single_card_model.dart';
export 'large_single_card_model.dart';

class LargeSingleCardWidget extends StatefulWidget {
  const LargeSingleCardWidget({
    super.key,
    required this.itemName,
    this.duration,
    this.rest,
    this.description,
    this.percentageValue,
    this.status,
    this.videoUrl,
    this.onFavouriteTapAction,
    this.onCardTapAction,
    this.onLinkButtonTapAction,
    this.onBackTapAction,
    bool? isFavourite,
    this.image,
    bool? showReviewsRow,
    bool? showIconRow,
    bool? showDurationRestRow,
    this.linkButtonLabel,
    this.muscleGroup,
    this.backButton,
    this.totalRating,
    this.ratingAverage,
    this.audioUrl,
    this.playerImageHeight,
  })  : this.isFavourite = isFavourite ?? false,
        this.showReviewsRow = showReviewsRow ?? false,
        this.showIconRow = showIconRow ?? false,
        this.showDurationRestRow = showDurationRestRow ?? false;

  final String? itemName;
  final int? duration;
  final int? rest;
  final String? description;
  final double? percentageValue;
  final String? status;
  final String? videoUrl;
  final Future Function()? onFavouriteTapAction;
  final Future Function()? onCardTapAction;
  final Future Function()? onLinkButtonTapAction;
  final Future Function()? onBackTapAction;
  final bool isFavourite;
  final String? image;
  final bool showReviewsRow;
  final bool showIconRow;
  final bool showDurationRestRow;
  final String? linkButtonLabel;
  final List<String>? muscleGroup;
  final Widget Function()? backButton;
  final double? totalRating;
  final double? ratingAverage;
  final String? audioUrl;
  final double? playerImageHeight;

  @override
  State<LargeSingleCardWidget> createState() => _LargeSingleCardWidgetState();
}

class _LargeSingleCardWidgetState extends State<LargeSingleCardWidget> {
  late LargeSingleCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LargeSingleCardModel());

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
        width: double.infinity,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              blurRadius: 4.0,
              color: FlutterFlowTheme.of(context).dropShadowM,
              offset: Offset(
                2.0,
                2.0,
              ),
            )
          ],
          gradient: LinearGradient(
            colors: [
              FlutterFlowTheme.of(context).cardGradient1,
              FlutterFlowTheme.of(context).cardGradient2
            ],
            stops: [0.0, 1.0],
            begin: AlignmentDirectional(-1.0, -0.87),
            end: AlignmentDirectional(1.0, 0.87),
          ),
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: FlutterFlowTheme.of(context).strokePrimary,
            width: 2.0,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(9.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: double.infinity,
                height: valueOrDefault<double>(
                  widget!.playerImageHeight,
                  169.0,
                ),
                decoration: BoxDecoration(),
                child: Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        borderRadius: BorderRadius.circular(4.0),
                      ),
                      child: Builder(
                        builder: (context) {
                          if (widget!.videoUrl == null ||
                              widget!.videoUrl == '') {
                            return Padding(
                              padding: EdgeInsets.all(1.0),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(4.0),
                                child: Image.network(
                                  widget!.image!,
                                  width: double.infinity,
                                  height: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            );
                          } else {
                            return Padding(
                              padding: EdgeInsets.all(1.0),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(4.0),
                                child: Image.network(
                                  widget!.image!,
                                  width: double.infinity,
                                  height: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                    if (widget!.status != null && widget!.status != '')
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
                              percentageValue: widget!.percentageValue!,
                            ),
                          ),
                        ),
                      ),
                    if (widget!.backButton != null)
                      Align(
                        alignment: AlignmentDirectional(-1.0, 1.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              8.0, 0.0, 0.0, 8.0),
                          child: Builder(builder: (_) {
                            return widget.backButton != null
                                ? widget.backButton!()
                                : SizedBox.shrink();
                          }),
                        ),
                      ),
                  ],
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (widget!.showReviewsRow)
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 8.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Stack(
                                  children: [
                                    Container(
                                      width: 24.0,
                                      height: 24.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(1.0),
                                        child: Container(
                                          width: 200.0,
                                          height: 200.0,
                                          clipBehavior: Clip.antiAlias,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                          ),
                                          child: Image.asset(
                                            'packages/whitelableapp_components_library_zjscap/assets/images/avatar1.jpg',
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          12.0, 0.0, 0.0, 0.0),
                                      child: Container(
                                        width: 24.0,
                                        height: 24.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.all(1.0),
                                          child: Container(
                                            width: 200.0,
                                            height: 200.0,
                                            clipBehavior: Clip.antiAlias,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                            ),
                                            child: Image.asset(
                                              'packages/whitelableapp_components_library_zjscap/assets/images/avatar2.jpg',
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          24.0, 0.0, 0.0, 0.0),
                                      child: Container(
                                        width: 24.0,
                                        height: 24.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.all(1.0),
                                          child: Container(
                                            width: 200.0,
                                            height: 200.0,
                                            clipBehavior: Clip.antiAlias,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                            ),
                                            child: Image.asset(
                                              'packages/whitelableapp_components_library_zjscap/assets/images/avatar3.jpg',
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Expanded(
                                  child: Text(
                                    '${widget!.totalRating?.toString()} (${widget!.ratingAverage?.toString()})'
                                        .maybeHandleOverflow(
                                      maxChars: 16,
                                      replacement: '…',
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'SF Pro Display',
                                          package:
                                              'whitelableapp_components_library_zjscap',
                                          color: FlutterFlowTheme.of(context)
                                              .textPrimary,
                                          fontSize: 14.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w300,
                                        ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 8.0)),
                            ),
                          ),
                        Align(
                          alignment: AlignmentDirectional(-1.0, 0.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 8.0),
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
                                    fontSize: 18.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ),
                        ),
                        if (widget!.description != null &&
                            widget!.description != '')
                          Align(
                            alignment: AlignmentDirectional(-1.0, 0.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 8.0),
                              child: Text(
                                valueOrDefault<String>(
                                  widget!.description,
                                  '--',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context)
                                          .textSecondary,
                                      fontSize: 14.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                            ),
                          ),
                        if (widget!.showDurationRestRow)
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 8.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                if (widget!.duration != null)
                                  Text(
                                    'Time ${valueOrDefault<String>(
                                      widget!.duration?.toString(),
                                      '0',
                                    )} secs',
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
                                if ((widget!.duration != null) &&
                                    (widget!.rest != null))
                                  SizedBox(
                                    height: 11.0,
                                    child: VerticalDivider(
                                      width: 1.0,
                                      thickness: 1.0,
                                      color:
                                          FlutterFlowTheme.of(context).gray300,
                                    ),
                                  ),
                                if (widget!.rest != null)
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Text(
                                        '${valueOrDefault<String>(
                                          widget!.rest?.toString(),
                                          '0',
                                        )} sec rest',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SF Pro Display',
                                              package:
                                                  'whitelableapp_components_library_zjscap',
                                              color:
                                                  FlutterFlowTheme.of(context)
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
                        if (widget!.muscleGroup!.length > 0)
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 8.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Expanded(
                                  child: Builder(
                                    builder: (context) {
                                      final muscles =
                                          widget!.muscleGroup?.toList() ?? [];

                                      return Wrap(
                                        spacing: 4.0,
                                        runSpacing: 0.0,
                                        alignment: WrapAlignment.start,
                                        crossAxisAlignment:
                                            WrapCrossAlignment.start,
                                        direction: Axis.horizontal,
                                        runAlignment: WrapAlignment.start,
                                        verticalDirection:
                                            VerticalDirection.down,
                                        clipBehavior: Clip.none,
                                        children: List.generate(muscles.length,
                                            (musclesIndex) {
                                          final musclesItem =
                                              muscles[musclesIndex];
                                          return Text(
                                            musclesItem,
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily: 'SF Pro Display',
                                                  package:
                                                      'whitelableapp_components_library_zjscap',
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .textSecondary,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.normal,
                                                ),
                                          );
                                        }),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        if (widget!.showIconRow)
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 8.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Icon(
                                  FFIcons.kinfo1,
                                  color: FlutterFlowTheme.of(context)
                                      .iconSecondary,
                                  size: 24.0,
                                ),
                                SizedBox(
                                  height: 12.0,
                                  child: VerticalDivider(
                                    width: 0.5,
                                    thickness: 1.0,
                                    color: FlutterFlowTheme.of(context)
                                        .strokeTertiary,
                                  ),
                                ),
                                Icon(
                                  Icons.arrow_upward,
                                  color: FlutterFlowTheme.of(context)
                                      .iconSecondary,
                                  size: 24.0,
                                ),
                                SizedBox(
                                  height: 12.0,
                                  child: VerticalDivider(
                                    width: 1.0,
                                    thickness: 1.0,
                                    color: FlutterFlowTheme.of(context)
                                        .strokeTertiary,
                                  ),
                                ),
                                Icon(
                                  Icons.warning_amber_rounded,
                                  color: FlutterFlowTheme.of(context)
                                      .iconSecondary,
                                  size: 26.0,
                                ),
                                SizedBox(
                                  height: 12.0,
                                  child: VerticalDivider(
                                    width: 1.0,
                                    thickness: 1.0,
                                    color: FlutterFlowTheme.of(context)
                                        .strokeTertiary,
                                  ),
                                ),
                                Icon(
                                  FFIcons.kshare,
                                  color: FlutterFlowTheme.of(context)
                                      .iconSecondary,
                                  size: 20.0,
                                ),
                              ].divide(SizedBox(width: 8.0)),
                            ),
                          ),
                        if (widget!.linkButtonLabel != null &&
                            widget!.linkButtonLabel != '')
                          Align(
                            alignment: AlignmentDirectional(-1.0, 0.0),
                            child: wrapWithModel(
                              model: _model.primaryLinkButtonDynamicModel,
                              updateCallback: () => safeSetState(() {}),
                              child: PrimaryLinkButtonDynamicWidget(
                                buttonName: valueOrDefault<String>(
                                  widget!.linkButtonLabel,
                                  '--',
                                ),
                                isDisabled: false,
                                buttonFontSize: 14,
                                onTap: () async {
                                  await widget.onLinkButtonTapAction?.call();
                                },
                              ),
                            ),
                          ),
                      ],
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
                            : FlutterFlowTheme.of(context).iconTertiaryColor,
                        FlutterFlowTheme.of(context).iconTertiaryColor,
                      ),
                      size: 24.0,
                    ),
                  ),
                ].divide(SizedBox(width: 8.0)),
              ),
            ].divide(SizedBox(height: 9.0)),
          ),
        ),
      ),
    );
  }
}
