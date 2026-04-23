import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'text_link_card_model.dart';
export 'text_link_card_model.dart';

class TextLinkCardWidget extends StatefulWidget {
  const TextLinkCardWidget({
    super.key,
    this.containerRadius,
    this.containerInnerPadding,
    this.mainText,
    this.mainTextFontSize,
    this.mainTextColor,
    this.containerBGColor,
    this.linkButtonName,
    this.linkButtonIsDisabled,
    this.linkButtonFontSize,
    this.linkButtonOnTap,
    this.subtextLeft,
    this.subtextLeftSize,
    this.subtextLeftColor,
    this.subtextRight,
    this.subtextRightSize,
    this.subtextRightColor,
    this.subtextIcon,
    this.linkButtonIcon,
    this.linkButtonTextColor,
  });

  final double? containerRadius;
  final double? containerInnerPadding;
  final String? mainText;
  final double? mainTextFontSize;
  final Color? mainTextColor;
  final Color? containerBGColor;
  final String? linkButtonName;
  final bool? linkButtonIsDisabled;
  final int? linkButtonFontSize;
  final Future Function()? linkButtonOnTap;
  final String? subtextLeft;
  final double? subtextLeftSize;
  final Color? subtextLeftColor;
  final String? subtextRight;
  final double? subtextRightSize;
  final Color? subtextRightColor;
  final Widget? subtextIcon;
  final Widget? linkButtonIcon;
  final Color? linkButtonTextColor;

  @override
  State<TextLinkCardWidget> createState() => _TextLinkCardWidgetState();
}

class _TextLinkCardWidgetState extends State<TextLinkCardWidget> {
  late TextLinkCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TextLinkCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: valueOrDefault<Color>(
          widget!.containerBGColor,
          FlutterFlowTheme.of(context).bGCardDark,
        ),
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.containerRadius,
          24.0,
        )),
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokePrimarySolid,
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(valueOrDefault<double>(
          widget!.containerInnerPadding,
          24.0,
        )),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    valueOrDefault<String>(
                      widget!.mainText,
                      'Slow breathing exercises',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: valueOrDefault<Color>(
                            widget!.mainTextColor,
                            Colors.white,
                          ),
                          fontSize: valueOrDefault<double>(
                            widget!.mainTextFontSize,
                            16.0,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        valueOrDefault<String>(
                          widget!.subtextLeft,
                          '5 min',
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: valueOrDefault<Color>(
                                widget!.subtextLeftColor,
                                Colors.white,
                              ),
                              fontSize: valueOrDefault<double>(
                                widget!.subtextLeftSize,
                                12.0,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.normal,
                            ),
                      ),
                      Container(
                        width: 1.0,
                        height: 8.0,
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).strokeSecondary,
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
                      widget!.subtextIcon!,
                      Text(
                        valueOrDefault<String>(
                          widget!.subtextRight,
                          'Quit the mind',
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: valueOrDefault<Color>(
                                widget!.subtextRightColor,
                                Colors.white,
                              ),
                              fontSize: valueOrDefault<double>(
                                widget!.subtextRightSize,
                                12.0,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.normal,
                            ),
                      ),
                    ].divide(SizedBox(width: 4.0)),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                GradientText(
                  valueOrDefault<String>(
                    widget!.linkButtonName,
                    '5 steps left',
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        color: FlutterFlowTheme.of(context).textPrimary,
                        fontSize: widget!.linkButtonFontSize?.toDouble(),
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w500,
                      ),
                  colors: [
                    FlutterFlowTheme.of(context).buttonPrimary1,
                    FlutterFlowTheme.of(context).buttonPrimary2
                  ],
                  gradientDirection: GradientDirection.ltr,
                  gradientType: GradientType.linear,
                ),
                widget!.linkButtonIcon!,
              ].divide(SizedBox(width: 4.0)),
            ),
          ],
        ),
      ),
    );
  }
}
