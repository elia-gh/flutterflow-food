import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'test_tile_model.dart';
export 'test_tile_model.dart';

class TestTileWidget extends StatefulWidget {
  const TestTileWidget({
    super.key,
    this.checkboxInitialValue,
    this.checkBorderColor,
    this.checkedColor,
    this.textButtonLabel,
    this.onToggleOn,
    this.onToggleOff,
    this.subLabel,
    bool? showPillButton,
    bool? showTextButton,
    this.label,
    this.onTapLink,
    this.pillButtonLabel,
    this.onTapPill,
  })  : this.showPillButton = showPillButton ?? false,
        this.showTextButton = showTextButton ?? false;

  final bool? checkboxInitialValue;
  final Color? checkBorderColor;
  final Color? checkedColor;
  final String? textButtonLabel;
  final Future Function()? onToggleOn;
  final Future Function()? onToggleOff;
  final String? subLabel;
  final bool showPillButton;
  final bool showTextButton;
  final String? label;
  final Future Function()? onTapLink;
  final String? pillButtonLabel;
  final Future Function()? onTapPill;

  @override
  State<TestTileWidget> createState() => _TestTileWidgetState();
}

class _TestTileWidgetState extends State<TestTileWidget> {
  late TestTileModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TestTileModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Theme(
              data: ThemeData(
                checkboxTheme: CheckboxThemeData(
                  visualDensity: VisualDensity.compact,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100.0),
                  ),
                ),
                unselectedWidgetColor: widget!.checkBorderColor,
              ),
              child: Checkbox(
                value: _model.checkboxValue ??= widget!.checkboxInitialValue!,
                onChanged: (newValue) async {
                  safeSetState(() => _model.checkboxValue = newValue!);
                  if (newValue!) {
                    await widget.onToggleOn?.call();
                  } else {
                    await widget.onToggleOff?.call();
                  }
                },
                side: (widget!.checkBorderColor != null)
                    ? BorderSide(
                        width: 2,
                        color: widget!.checkBorderColor!,
                      )
                    : null,
                activeColor: valueOrDefault<Color>(
                  widget!.checkedColor,
                  FlutterFlowTheme.of(context).checkboxTest,
                ),
                checkColor: FlutterFlowTheme.of(context).info,
              ),
            ),
            Container(
              width: 195.0,
              decoration: BoxDecoration(),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    valueOrDefault<String>(
                      widget!.label,
                      'Smash Today’s HIIT Workout ',
                    ),
                    style: FlutterFlowTheme.of(context).labelLarge.override(
                          font: GoogleFonts.montserrat(
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).textPrimary,
                          fontSize: 14.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                          fontStyle:
                              FlutterFlowTheme.of(context).labelLarge.fontStyle,
                        ),
                  ),
                  Text(
                    valueOrDefault<String>(
                      widget!.subLabel,
                      '3-session-per-week high-intensity interval training (HIIT) cycle can raise VO₂ max by ≈ 10 % in as little as six weeks.',
                    ),
                    style: FlutterFlowTheme.of(context).labelSmall.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          fontSize: 10.0,
                          letterSpacing: 0.02,
                          lineHeight: 1.4,
                        ),
                  ),
                ].divide(SizedBox(height: 8.0)),
              ),
            ),
            Stack(
              children: [
                if (widget!.textButtonLabel != null &&
                        widget!.textButtonLabel != ''
                    ? widget!.showTextButton
                    : widget!.showPillButton)
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      await widget.onTapLink?.call();
                    },
                    child: Text(
                      valueOrDefault<String>(
                        widget!.textButtonLabel,
                        'Start >',
                      ),
                      style: FlutterFlowTheme.of(context).labelLarge.override(
                            font: GoogleFonts.montserrat(
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).testTextColor,
                            fontSize: 14.0,
                            letterSpacing: 0.02,
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontStyle,
                            lineHeight: 1.4,
                          ),
                    ),
                  ),
                if (widget!.pillButtonLabel != null &&
                        widget!.pillButtonLabel != ''
                    ? widget!.showPillButton
                    : widget!.showTextButton)
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      await widget.onTapPill?.call();
                    },
                    child: Container(
                      width: 80.0,
                      height: 22.0,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFF6F4E07),
                            Color(0xFFAE8932),
                            Color(0xFF6F4E07)
                          ],
                          stops: [0.0, 0.48, 0.9],
                          begin: AlignmentDirectional(1.0, 0.98),
                          end: AlignmentDirectional(-1.0, -0.98),
                        ),
                        borderRadius: BorderRadius.circular(58.0),
                      ),
                      child: Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Text(
                          valueOrDefault<String>(
                            widget!.pillButtonLabel,
                            'Purchase',
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodySmall.override(
                                    font: GoogleFonts.montserrat(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .fontStyle,
                                    lineHeight: 1.2,
                                  ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ].divide(SizedBox(width: 10.0)),
        ),
        Divider(
          thickness: 1.0,
          color: FlutterFlowTheme.of(context).strokeSecondary,
        ),
      ].divide(SizedBox(height: 8.0)),
    );
  }
}
