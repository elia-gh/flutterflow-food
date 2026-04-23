import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'slidable_list_item_model.dart';
export 'slidable_list_item_model.dart';

class SlidableListItemWidget extends StatefulWidget {
  const SlidableListItemWidget({
    super.key,
    required this.content,
    this.frontButton1Width,
    this.reatButton1Width,
    this.rearButton1OnTapAction,
    this.frontButton1OnTapAction,
    this.rearButton1,
    this.frontButton1,
    required this.sliderInnerBGColor,
    this.rearButton2,
    this.frontButton2,
    this.rearButton2Width,
    this.frontButton2Width,
    this.rearButton2TapAction,
    this.frontButton2TapAction,
    bool? has2ndButton,
    double? containerHeight,
  })  : this.has2ndButton = has2ndButton ?? false,
        this.containerHeight = containerHeight ?? 85.0;

  final Widget Function()? content;
  final double? frontButton1Width;
  final double? reatButton1Width;
  final Future Function()? rearButton1OnTapAction;
  final Future Function()? frontButton1OnTapAction;
  final Widget Function()? rearButton1;
  final Widget Function()? frontButton1;
  final Color? sliderInnerBGColor;
  final Widget Function()? rearButton2;
  final Widget Function()? frontButton2;
  final double? rearButton2Width;
  final double? frontButton2Width;
  final Future Function()? rearButton2TapAction;
  final Future Function()? frontButton2TapAction;
  final bool has2ndButton;
  final double containerHeight;

  @override
  State<SlidableListItemWidget> createState() => _SlidableListItemWidgetState();
}

class _SlidableListItemWidgetState extends State<SlidableListItemWidget> {
  late SlidableListItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SlidableListItemModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragEnd: (details) async {
        if (widget!.rearButton1 == null) {
          if (_model.offsetX != widget!.frontButton1Width) {
            _model.offsetX = 0.0;
            _model.btnLayer1OffsetX = 0.0;
            _model.generalOpacity2 = 0.0;
            _model.generalOpacity = 0.0;
            safeSetState(() {});
          }
        } else if (widget!.frontButton1 == null) {
          if (_model.offsetX != (-(widget!.reatButton1Width!))) {
            _model.offsetX = 0.0;
            _model.btnLayer1OffsetX = 0.0;
            _model.generalOpacity2 = 0.0;
            _model.generalOpacity = 0.0;
            safeSetState(() {});
          }
        } else {
          if (!((_model.offsetX ==
                  valueOrDefault<double>(
                    widget!.frontButton1Width,
                    100.0,
                  )) ||
              (_model.offsetX == (-(widget!.reatButton1Width!))))) {
            _model.offsetX = 0.0;
            _model.btnLayer1OffsetX = 0.0;
            _model.generalOpacity2 = 0.0;
            _model.generalOpacity = 0.0;
            safeSetState(() {});
          }
        }

        if (widget!.rearButton2 == null) {
          if (_model.btnLayer1OffsetX != widget!.frontButton2Width) {
            _model.btnLayer1OffsetX = 0.0;
            _model.generalOpacity2 = 0.0;
            safeSetState(() {});
          }
        } else if (widget!.frontButton2 == null) {
          if (_model.btnLayer1OffsetX != (-(widget!.rearButton2Width!))) {
            _model.btnLayer1OffsetX = 0.0;
            _model.generalOpacity2 = 0.0;
            safeSetState(() {});
          }
        } else {
          if (!((_model.btnLayer1OffsetX == (-(widget!.rearButton2Width!))) ||
              (_model.btnLayer1OffsetX == widget!.frontButton2Width))) {
            _model.btnLayer1OffsetX = 0.0;
            _model.generalOpacity2 = 0.0;
            safeSetState(() {});
          }
        }
      },
      onHorizontalDragUpdate: (details) async {
        if (widget!.rearButton1 == null) {
          _model.offsetX = (details.delta.dx + (_model.offsetX!))
              .clamp(0, (widget!.frontButton1Width!));
          safeSetState(() {});
        } else if (widget!.frontButton1 == null) {
          _model.offsetX = (details.delta.dx + (_model.offsetX!))
              .clamp(-(widget!.reatButton1Width!), 0);
          safeSetState(() {});
        } else {
          _model.offsetX = (details.delta.dx + (_model.offsetX!)).clamp(
              -(widget!.reatButton1Width!), (widget!.frontButton1Width!));
          safeSetState(() {});
        }

        _model.generalOpacity =
            (details.delta.dx + (_model.offsetX!)).abs().clamp(0, 100) / 100;
        safeSetState(() {});
        if (widget!.rearButton2 == null) {
          if (_model.offsetX != widget!.frontButton1Width) {
            return;
          }
          _model.btnLayer1OffsetX = (details.delta.dx + (_model.offsetX!))
              .clamp(0, (widget!.frontButton2Width!));
          safeSetState(() {});
        } else if (widget!.frontButton2 == null) {
          if (_model.offsetX != (-(widget!.reatButton1Width!))) {
            return;
          }
          _model.btnLayer1OffsetX =
              (details.delta.dx + (_model.btnLayer1OffsetX!))
                  .clamp(-(widget!.rearButton2Width!), 0);
          safeSetState(() {});
        } else if ((widget!.frontButton2 != null) &&
            (widget!.rearButton2 != null)) {
          if (!((_model.offsetX == widget!.frontButton1Width) ||
              (_model.offsetX == (-(widget!.reatButton1Width!))))) {
            return;
          }
          _model.btnLayer1OffsetX =
              (details.delta.dx + (_model.btnLayer1OffsetX!)).clamp(
                  -valueOrDefault<double>(
                    widget!.rearButton2Width,
                    0.0,
                  ),
                  valueOrDefault<double>(
                    widget!.frontButton2Width,
                    0.0,
                  ));
          safeSetState(() {});
        } else {
          return;
        }

        _model.generalOpacity2 = (details.delta.dx + (_model.btnLayer1OffsetX!))
                .abs()
                .clamp(0, 100) /
            100;
        safeSetState(() {});
      },
      child: ClipRRect(
        child: Container(
          height: widget!.containerHeight,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).bGCardSubcard1,
          ),
          child: Stack(
            children: [
              Opacity(
                opacity: _model.generalOpacity!,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.0),
                  child: Container(
                    width: double.infinity,
                    height: widget!.containerHeight,
                    decoration: BoxDecoration(
                      color: valueOrDefault<Color>(
                        widget!.sliderInnerBGColor,
                        Color(0x33000000),
                      ),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 2.0,
                          color: Color(0xFF171210),
                          offset: Offset(
                            1.0,
                            1.0,
                          ),
                        )
                      ],
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(3.0, 3.0, 3.0, 1.0),
                      child: Container(
                        width: double.infinity,
                        height: double.infinity,
                        decoration: BoxDecoration(
                          color: valueOrDefault<Color>(
                            widget!.sliderInnerBGColor,
                            FlutterFlowTheme.of(context).bGCardSubcard1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 2.0,
                              color:
                                  FlutterFlowTheme.of(context).bGCardPrimary1,
                              offset: Offset(
                                1.0,
                                1.0,
                              ),
                            )
                          ],
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Transform.translate(
                offset: Offset(_model.btnLayer1OffsetX!, 0.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.0),
                  child: Container(
                    width: double.infinity,
                    height: widget!.containerHeight,
                    decoration: BoxDecoration(
                      color: valueOrDefault<Color>(
                        widget!.sliderInnerBGColor,
                        FlutterFlowTheme.of(context).bGCardSubcard1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 2.0,
                          color: Color(0xFF171210),
                          offset: Offset(
                            1.0,
                            1.0,
                          ),
                        )
                      ],
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(3.0, 3.0, 3.0, 1.0),
                      child: Container(
                        width: double.infinity,
                        height: double.infinity,
                        decoration: BoxDecoration(
                          color: valueOrDefault<Color>(
                            widget!.sliderInnerBGColor,
                            FlutterFlowTheme.of(context).bGCardSubcard1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 2.0,
                              color:
                                  FlutterFlowTheme.of(context).bGCardPrimary1,
                              offset: Offset(
                                1.0,
                                1.0,
                              ),
                            )
                          ],
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(0.0),
                child: Container(
                  width: double.infinity,
                  height: widget!.containerHeight,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).bGCardSubcard1,
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 4.0,
                        color: FlutterFlowTheme.of(context).bGCardSubcard1,
                        offset: Offset(
                          2.0,
                          2.0,
                        ),
                      )
                    ],
                    borderRadius: BorderRadius.circular(0.0),
                  ),
                  child: Stack(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    children: [
                      if (_model.btnLayer1OffsetX! > 0.0)
                        Opacity(
                          opacity: _model.generalOpacity2!,
                          child: Align(
                            alignment: AlignmentDirectional(-1.0, 0.0),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await widget.frontButton2TapAction?.call();
                                _model.offsetX = 0.0;
                                _model.btnLayer1OffsetX = 0.0;
                                _model.generalOpacity2 = 0.0;
                                _model.generalOpacity = 0.0;
                                safeSetState(() {});
                              },
                              child: AnimatedContainer(
                                duration: Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                                width: widget!.frontButton2Width,
                                height: widget!.containerHeight,
                                decoration: BoxDecoration(),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 3.0),
                                  child: Builder(
                                    builder: (context) {
                                      if (_model.btnLayer1OffsetX ==
                                          widget!.frontButton2Width) {
                                        return Builder(builder: (_) {
                                          return widget.frontButton2 != null
                                              ? widget.frontButton2!()
                                              : SizedBox.shrink();
                                        });
                                      } else {
                                        return Column(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Lottie.asset(
                                              'packages/whitelableapp_components_library_zjscap/assets/jsons/Animation_-_1750993236842.json',
                                              width: 24.0,
                                              height: 24.0,
                                              fit: BoxFit.contain,
                                              animate: true,
                                            ),
                                            Text(
                                              'Loading new option',
                                              textAlign: TextAlign.center,
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        package:
                                                            'whitelableapp_components_library_zjscap',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .textSecondary,
                                                        fontSize: 10.0,
                                                        letterSpacing: 0.0,
                                                      ),
                                            ),
                                          ].divide(SizedBox(height: 4.0)),
                                        );
                                      }
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      if (_model.btnLayer1OffsetX! < 0.0)
                        Opacity(
                          opacity: _model.generalOpacity2!,
                          child: Align(
                            alignment: AlignmentDirectional(1.0, 0.0),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await widget.rearButton2TapAction?.call();
                                _model.offsetX = 0.0;
                                _model.btnLayer1OffsetX = 0.0;
                                _model.generalOpacity2 = 0.0;
                                _model.generalOpacity = 0.0;
                                safeSetState(() {});
                              },
                              child: AnimatedContainer(
                                duration: Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                                width: widget!.rearButton2Width,
                                height: widget!.containerHeight,
                                decoration: BoxDecoration(),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 3.0),
                                  child: Builder(
                                    builder: (context) {
                                      if (_model.btnLayer1OffsetX ==
                                          (-(widget!.rearButton2Width!))) {
                                        return Builder(builder: (_) {
                                          return widget.rearButton2 != null
                                              ? widget.rearButton2!()
                                              : SizedBox.shrink();
                                        });
                                      } else {
                                        return Column(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Lottie.asset(
                                              'packages/whitelableapp_components_library_zjscap/assets/jsons/Animation_-_1750993236842.json',
                                              width: 24.0,
                                              height: 24.0,
                                              fit: BoxFit.contain,
                                              animate: true,
                                            ),
                                            Text(
                                              'Loading',
                                              textAlign: TextAlign.center,
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        package:
                                                            'whitelableapp_components_library_zjscap',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .textSecondary,
                                                        fontSize: 10.0,
                                                        letterSpacing: 0.0,
                                                      ),
                                            ),
                                          ].divide(SizedBox(height: 4.0)),
                                        );
                                      }
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      if (_model.offsetX! > 0.0)
                        Align(
                          alignment: AlignmentDirectional(-1.0, 0.0),
                          child: Transform.translate(
                            offset: Offset(_model.btnLayer1OffsetX!, 0.0),
                            child: Opacity(
                              opacity: _model.generalOpacity!,
                              child: InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  await widget.frontButton1OnTapAction?.call();
                                  _model.offsetX = 0.0;
                                  _model.btnLayer1OffsetX = 0.0;
                                  _model.generalOpacity2 = 0.0;
                                  _model.generalOpacity = 0.0;
                                  safeSetState(() {});
                                },
                                child: AnimatedContainer(
                                  duration: Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                  width: valueOrDefault<double>(
                                    widget!.frontButton1Width,
                                    100.0,
                                  ),
                                  height: widget!.containerHeight,
                                  decoration: BoxDecoration(),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 3.0),
                                    child: Builder(
                                      builder: (context) {
                                        if (_model.offsetX ==
                                            widget!.frontButton1Width) {
                                          return Builder(builder: (_) {
                                            return widget.frontButton1 != null
                                                ? widget.frontButton1!()
                                                : SizedBox.shrink();
                                          });
                                        } else {
                                          return Column(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Lottie.asset(
                                                'packages/whitelableapp_components_library_zjscap/assets/jsons/Animation_-_1750993236842.json',
                                                width: 24.0,
                                                height: 24.0,
                                                fit: BoxFit.contain,
                                                animate: true,
                                              ),
                                              Text(
                                                'Loading new option',
                                                textAlign: TextAlign.center,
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
                                                              .textSecondary,
                                                          fontSize: 10.0,
                                                          letterSpacing: 0.0,
                                                        ),
                                              ),
                                            ].divide(SizedBox(height: 4.0)),
                                          );
                                        }
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      if (_model.offsetX! < 0.0)
                        Align(
                          alignment: AlignmentDirectional(1.0, 0.0),
                          child: Transform.translate(
                            offset: Offset(_model.btnLayer1OffsetX!, 0.0),
                            child: Opacity(
                              opacity: _model.generalOpacity!,
                              child: InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  await widget.rearButton1OnTapAction?.call();
                                  _model.offsetX = 0.0;
                                  _model.btnLayer1OffsetX = 0.0;
                                  _model.generalOpacity2 = 0.0;
                                  _model.generalOpacity = 0.0;
                                  safeSetState(() {});
                                },
                                child: AnimatedContainer(
                                  duration: Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                  width: valueOrDefault<double>(
                                    widget!.reatButton1Width,
                                    100.0,
                                  ),
                                  height: widget!.containerHeight,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(12.0),
                                      bottomRight: Radius.circular(12.0),
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 3.0),
                                    child: Builder(
                                      builder: (context) {
                                        if (_model.offsetX ==
                                            (-(widget!.reatButton1Width!))) {
                                          return Builder(builder: (_) {
                                            return widget.rearButton1 != null
                                                ? widget.rearButton1!()
                                                : SizedBox.shrink();
                                          });
                                        } else {
                                          return Column(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Lottie.asset(
                                                'packages/whitelableapp_components_library_zjscap/assets/jsons/Animation_-_1750993236842.json',
                                                width: 24.0,
                                                height: 24.0,
                                                fit: BoxFit.contain,
                                                animate: true,
                                              ),
                                              Text(
                                                'Loading new option',
                                                textAlign: TextAlign.center,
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
                                                              .textSecondary,
                                                          fontSize: 10.0,
                                                          letterSpacing: 0.0,
                                                        ),
                                              ),
                                            ].divide(SizedBox(height: 4.0)),
                                          );
                                        }
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      Transform.translate(
                        offset: Offset(_model.btnLayer1OffsetX!, 0.0),
                        child: Transform.translate(
                          offset: Offset(_model.offsetX!, 0.0),
                          child: ClipRRect(
                            child: Container(
                              width: double.infinity,
                              height: widget!.containerHeight,
                              decoration: BoxDecoration(),
                              child: Builder(builder: (_) {
                                return widget.content != null
                                    ? widget.content!()
                                    : SizedBox.shrink();
                              }),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
