import '/badges/circle_badge_percentage/circle_badge_percentage_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'small_list_card_model.dart';
export 'small_list_card_model.dart';

class SmallListCardWidget extends StatefulWidget {
  const SmallListCardWidget({
    super.key,
    required this.cardLabel,
    required this.cardImage,
    this.percentageValue,
    this.description,
    this.quantity,
    this.minutes,
    this.calories,
    required this.foodStatus,
    this.onCardTapAction,
  });

  final String? cardLabel;
  final String? cardImage;
  final double? percentageValue;
  final String? description;
  final String? quantity;
  final String? minutes;
  final String? calories;
  final String? foodStatus;
  final Future Function()? onCardTapAction;

  @override
  State<SmallListCardWidget> createState() => _SmallListCardWidgetState();
}

class _SmallListCardWidgetState extends State<SmallListCardWidget> {
  late SmallListCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SmallListCardModel());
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
        decoration: BoxDecoration(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 8.0),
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
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),

                              // check to show description or item properties
                              Builder(
                                builder: (context) {
                                  if (widget!.description != null &&
                                      widget!.description != '') {
                                    return Text(
                                      valueOrDefault<String>(
                                        widget!.description,
                                        'No description',
                                      ),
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
                                    );
                                  } else {
                                    return SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          AutoSizeText(
                                            valueOrDefault<String>(
                                              widget!.quantity,
                                              '--',
                                            ),
                                            minFontSize: 8.0,
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily: 'SF Pro Display',
                                                  package:
                                                      'whitelableapp_components_library_zjscap',
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryText,
                                                  fontSize: 12.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.normal,
                                                ),
                                          ),
                                          SizedBox(
                                            height: 11.0,
                                            child: VerticalDivider(
                                              width: 1.0,
                                              thickness: 1.0,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .gray300,
                                            ),
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              FaIcon(
                                                FontAwesomeIcons.clock,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .iconSecondary,
                                                size: 14.0,
                                              ),
                                              AutoSizeText(
                                                valueOrDefault<String>(
                                                  widget!.minutes,
                                                  '--',
                                                ),
                                                minFontSize: 8.0,
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'SF Pro Display',
                                                          package:
                                                              'whitelableapp_components_library_zjscap',
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          fontSize: 12.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                        ),
                                              ),
                                            ].divide(SizedBox(width: 4.0)),
                                          ),
                                          SizedBox(
                                            height: 11.0,
                                            child: VerticalDivider(
                                              width: 1.0,
                                              thickness: 1.0,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .gray300,
                                            ),
                                          ),
                                          AutoSizeText(
                                            valueOrDefault<String>(
                                              widget!.calories,
                                              '--',
                                            ),
                                            minFontSize: 8.0,
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily: 'SF Pro Display',
                                                  package:
                                                      'whitelableapp_components_library_zjscap',
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryText,
                                                  fontSize: 12.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.normal,
                                                ),
                                          ),
                                        ].divide(SizedBox(width: 8.0)),
                                      ),
                                    );
                                  }
                                },
                              ),
                            ].divide(SizedBox(height: 2.0)),
                          ),
                        ),

                        // check to show progressbar or check icon
                        Builder(
                          builder: (context) {
                            if (valueOrDefault<bool>(
                              widget!.percentageValue! > 0.0,
                              false,
                            )) {
                              return wrapWithModel(
                                model: _model.circleBadgePercentageModel,
                                updateCallback: () => safeSetState(() {}),
                                child: CircleBadgePercentageWidget(
                                  progress: widget!.percentageValue,
                                  value: widget!.foodStatus,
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
                                    color: FlutterFlowTheme.of(context)
                                        .iconTertiary,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.check_sharp,
                                    color: FlutterFlowTheme.of(context)
                                        .iconDarkColor,
                                    size: 12.0,
                                  ),
                                ),
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ].divide(SizedBox(width: 12.0)).addToEnd(SizedBox(width: 12.0)),
              ),
            ),
            Divider(
              height: 1.0,
              thickness: 1.0,
              color: FlutterFlowTheme.of(context).alternate,
            ),
          ],
        ),
      ),
    );
  }
}
