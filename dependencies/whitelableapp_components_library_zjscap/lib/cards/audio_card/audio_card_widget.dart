import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'audio_card_model.dart';
export 'audio_card_model.dart';

class AudioCardWidget extends StatefulWidget {
  const AudioCardWidget({
    super.key,
    required this.title,
    required this.favoriteIconAction,
    required this.image,
    this.itemDescription,
    double? innerPadding,
    this.bgCardColorLeft,
    this.bgCardColorRight,
    this.imageHeight,
    this.itemDescription2,
    this.width,
    bool? isCard,
    double? imageWidth,
    bool? hasAudioPlayer,
    this.borderColor,
  })  : this.innerPadding = innerPadding ?? 10.0,
        this.isCard = isCard ?? true,
        this.imageWidth = imageWidth ?? 44.0,
        this.hasAudioPlayer = hasAudioPlayer ?? false;

  final String? title;
  final Future Function()? favoriteIconAction;
  final String? image;
  final String? itemDescription;
  final double innerPadding;
  final Color? bgCardColorLeft;
  final Color? bgCardColorRight;
  final double? imageHeight;
  final String? itemDescription2;
  final double? width;
  final bool isCard;
  final double imageWidth;
  final bool hasAudioPlayer;
  final Color? borderColor;

  @override
  State<AudioCardWidget> createState() => _AudioCardWidgetState();
}

class _AudioCardWidgetState extends State<AudioCardWidget> {
  late AudioCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AudioCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget!.isCard ? widget!.width : MediaQuery.sizeOf(context).width,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: 4.0,
            color: FlutterFlowTheme.of(context).dropShadowM,
            offset: Offset(
              0.0,
              2.0,
            ),
          )
        ],
        gradient: LinearGradient(
          colors: [
            valueOrDefault<Color>(
              widget!.bgCardColorLeft,
              FlutterFlowTheme.of(context).bGCardPrimary1,
            ),
            valueOrDefault<Color>(
              widget!.bgCardColorRight,
              FlutterFlowTheme.of(context).bGCardPrimary2,
            )
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.borderColor,
            FlutterFlowTheme.of(context).strokePrimary,
          ),
          width: 2.0,
        ),
      ),
      child: Builder(
        builder: (context) {
          if (widget!.isCard) {
            return Padding(
              padding: EdgeInsetsDirectional.fromSTEB(8.0, 8.0, 8.0, 12.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: valueOrDefault<double>(
                      widget!.imageHeight,
                      151.5,
                    ),
                    child: Stack(
                      children: [
                        Padding(
                          padding: EdgeInsets.all(1.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12.0),
                            child: Image.network(
                              valueOrDefault<String>(
                                widget!.image,
                                'https://images.unsplash.com/photo-1512620230221-c041ac15d906?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxMHx8Y2FjdHVzfGVufDB8fHx8MTc1MDc1MjIyMnww&ixlib=rb-4.1.0&q=80&w=1080',
                              ),
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          height: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(11.0),
                            border: Border.all(
                              color: FlutterFlowTheme.of(context).strokeWhite,
                              width: 1.0,
                            ),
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
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Align(
                                alignment: AlignmentDirectional(-1.0, 0.0),
                                child: Text(
                                  valueOrDefault<String>(
                                    widget!.title,
                                    'Title',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        package:
                                            'whitelableapp_components_library_zjscap',
                                        fontSize: 14.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  if (widget!.itemDescription != null &&
                                      widget!.itemDescription != '')
                                    Align(
                                      alignment:
                                          AlignmentDirectional(-1.0, 0.0),
                                      child: Text(
                                        valueOrDefault<String>(
                                          widget!.itemDescription,
                                          '5 min',
                                        ).maybeHandleOverflow(
                                          maxChars: 200,
                                          replacement: '…',
                                        ),
                                        textAlign: TextAlign.start,
                                        maxLines: 2,
                                        style: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              fontFamily: 'SF Pro Display',
                                              package:
                                                  'whitelableapp_components_library_zjscap',
                                              fontSize: 12.0,
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ),
                                  Container(
                                    width: 1.0,
                                    height: 8.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .strokeSecondary,
                                      boxShadow: [
                                        BoxShadow(
                                          blurRadius: 0.0,
                                          color: Color(0xCC000000),
                                          offset: Offset(
                                            1.0,
                                            0.0,
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                  if (widget!.itemDescription2 != null &&
                                      widget!.itemDescription2 != '')
                                    Align(
                                      alignment:
                                          AlignmentDirectional(-1.0, 0.0),
                                      child: Text(
                                        valueOrDefault<String>(
                                          widget!.itemDescription2,
                                          'Sleep, Calm',
                                        ).maybeHandleOverflow(
                                          maxChars: 200,
                                          replacement: '…',
                                        ),
                                        textAlign: TextAlign.start,
                                        maxLines: 2,
                                        style: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              fontFamily: 'SF Pro Display',
                                              package:
                                                  'whitelableapp_components_library_zjscap',
                                              fontSize: 12.0,
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ),
                                ].divide(SizedBox(width: 4.0)),
                              ),
                            ].divide(SizedBox(height: 8.0)),
                          ),
                        ),
                      ),
                      InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          await widget.favoriteIconAction?.call();
                          _model.isFavourite = !_model.isFavourite;
                          safeSetState(() {});
                        },
                        child: Icon(
                          FFIcons.kheart,
                          color: valueOrDefault<Color>(
                            _model.isFavourite
                                ? FlutterFlowTheme.of(context).progressAvoid
                                : FlutterFlowTheme.of(context).iconSecondary,
                            FlutterFlowTheme.of(context).icon,
                          ),
                          size: 16.0,
                        ),
                      ),
                    ].divide(SizedBox(width: 8.0)),
                  ),
                ].divide(SizedBox(height: 9.0)),
              ),
            );
          } else {
            return Padding(
              padding: EdgeInsets.all(8.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Container(
                        width: valueOrDefault<double>(
                          widget!.imageWidth,
                          44.0,
                        ),
                        height: valueOrDefault<double>(
                          widget!.imageHeight,
                          44.0,
                        ),
                        child: Stack(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(1.0),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12.0),
                                child: Image.network(
                                  valueOrDefault<String>(
                                    widget!.image,
                                    'https://images.unsplash.com/photo-1512620230221-c041ac15d906?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxMHx8Y2FjdHVzfGVufDB8fHx8MTc1MDc1MjIyMnww&ixlib=rb-4.1.0&q=80&w=1080',
                                  ),
                                  width: valueOrDefault<double>(
                                    widget!.imageWidth,
                                    44.0,
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(11.0),
                                border: Border.all(
                                  color:
                                      FlutterFlowTheme.of(context).strokeWhite,
                                  width: 1.0,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Flexible(
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: SingleChildScrollView(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Align(
                                      alignment:
                                          AlignmentDirectional(-1.0, 0.0),
                                      child: Text(
                                        valueOrDefault<String>(
                                          widget!.title,
                                          'Title',
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SF Pro Display',
                                              package:
                                                  'whitelableapp_components_library_zjscap',
                                              fontSize: 14.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                            ),
                                      ),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        if (widget!.itemDescription != null &&
                                            widget!.itemDescription != '')
                                          Align(
                                            alignment:
                                                AlignmentDirectional(-1.0, 0.0),
                                            child: Text(
                                              valueOrDefault<String>(
                                                widget!.itemDescription,
                                                '5 min',
                                              ).maybeHandleOverflow(
                                                maxChars: 200,
                                                replacement: '…',
                                              ),
                                              textAlign: TextAlign.start,
                                              maxLines: 2,
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        package:
                                                            'whitelableapp_components_library_zjscap',
                                                        fontSize: 12.0,
                                                        letterSpacing: 0.0,
                                                      ),
                                            ),
                                          ),
                                        Container(
                                          width: 1.0,
                                          height: 8.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .strokeSecondary,
                                            boxShadow: [
                                              BoxShadow(
                                                blurRadius: 0.0,
                                                color: Color(0xCC000000),
                                                offset: Offset(
                                                  1.0,
                                                  0.0,
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                        if (widget!.itemDescription2 != null &&
                                            widget!.itemDescription2 != '')
                                          Align(
                                            alignment:
                                                AlignmentDirectional(-1.0, 0.0),
                                            child: Text(
                                              valueOrDefault<String>(
                                                widget!.itemDescription2,
                                                'Sleep, Calm',
                                              ).maybeHandleOverflow(
                                                maxChars: 200,
                                                replacement: '…',
                                              ),
                                              textAlign: TextAlign.start,
                                              maxLines: 2,
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        package:
                                                            'whitelableapp_components_library_zjscap',
                                                        fontSize: 12.0,
                                                        letterSpacing: 0.0,
                                                      ),
                                            ),
                                          ),
                                      ].divide(SizedBox(width: 4.0)),
                                    ),
                                  ].divide(SizedBox(height: 8.0)),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 4.0, 0.0),
                              child: InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  await widget.favoriteIconAction?.call();
                                  _model.isFavourite = !_model.isFavourite;
                                  safeSetState(() {});
                                },
                                child: Icon(
                                  FFIcons.kheart,
                                  color: valueOrDefault<Color>(
                                    _model.isFavourite
                                        ? FlutterFlowTheme.of(context)
                                            .progressAvoid
                                        : FlutterFlowTheme.of(context)
                                            .iconSecondary,
                                    FlutterFlowTheme.of(context).icon,
                                  ),
                                  size: 16.0,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ].divide(SizedBox(width: 14.0)),
                  ),
                  if (widget!.hasAudioPlayer)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12.0),
                      child: Container(
                        constraints: BoxConstraints(
                          maxHeight: 169.0,
                        ),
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
                          borderRadius: BorderRadius.circular(12.0),
                          border: Border.all(
                            color: FlutterFlowTheme.of(context).strokeSecondary,
                            width: 2.0,
                          ),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0x80D2B5BF), Color(0x00FFFFFF)],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(0.0, -1.0),
                              end: AlignmentDirectional(0, 1.0),
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                8.0, 8.0, 11.0, 8.0),
                            child: Container(
                              width: double.infinity,
                              height: 45.0,
                              child: custom_widgets.CustomAudioPlayerV2(
                                width: double.infinity,
                                height: 45.0,
                                audioUrl:
                                    'https://filesamples.com/samples/audio/mp3/sample3.mp3',
                                durationFontColor:
                                    FlutterFlowTheme.of(context).textPrimary,
                                iconColor:
                                    FlutterFlowTheme.of(context).iconPrimary,
                                iconSize: 14.0,
                                waveColor:
                                    FlutterFlowTheme.of(context).buttonPrimary2,
                                idleColor:
                                    FlutterFlowTheme.of(context).iconSecondary,
                                barWidth: 3.0,
                                barGap: 5.0,
                                verticalInset: 12.0,
                                buttonSize: 44.0,
                                buttonBgColor: FlutterFlowTheme.of(context)
                                    .buttonSecondaryDefault,
                                buttonShadowColor:
                                    FlutterFlowTheme.of(context).dropShadowS2,
                                buttonBorderColor: FlutterFlowTheme.of(context)
                                    .strokeButtonSecondary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ].divide(SizedBox(height: 10.0)),
              ),
            );
          }
        },
      ),
    );
  }
}
