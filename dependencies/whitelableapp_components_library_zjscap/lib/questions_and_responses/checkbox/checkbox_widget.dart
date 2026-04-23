import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'checkbox_model.dart';
export 'checkbox_model.dart';

class CheckboxWidget extends StatefulWidget {
  const CheckboxWidget({
    super.key,
    this.containerBorderColor,
    this.containerRadius,
    this.innerPadding,
    this.checkboxColor,
    this.checkboxSize,
    this.checkboxLabel,
    this.checkboxSubLabel,
    this.labelSize,
    this.imageSize,
    this.imageUrl,
    bool? showLinkButton,
    bool? isRadioButton,
    this.onTapAction,
    this.checkboxTopPadding,
    this.selectionGroup,
    this.itemValue,
    required this.checkboxAlignment,
    this.checkboxIconSize,
    this.onLinkBtnTapAction,
  })  : this.showLinkButton = showLinkButton ?? false,
        this.isRadioButton = isRadioButton ?? false;

  final Color? containerBorderColor;
  final double? containerRadius;
  final double? innerPadding;
  final Color? checkboxColor;
  final double? checkboxSize;
  final String? checkboxLabel;
  final String? checkboxSubLabel;
  final double? labelSize;
  final double? imageSize;
  final String? imageUrl;
  final bool showLinkButton;
  final bool isRadioButton;
  final Future Function()? onTapAction;
  final double? checkboxTopPadding;
  final List<String>? selectionGroup;
  final String? itemValue;
  final CheckboxAlignment? checkboxAlignment;
  final double? checkboxIconSize;
  final Future Function()? onLinkBtnTapAction;

  @override
  State<CheckboxWidget> createState() => _CheckboxWidgetState();
}

class _CheckboxWidgetState extends State<CheckboxWidget> {
  late CheckboxModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CheckboxModel());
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
        await widget.onTapAction?.call();
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(valueOrDefault<double>(
            widget!.containerRadius,
            0.0,
          )),
          border: Border.all(
            color: valueOrDefault<Color>(
              widget!.containerBorderColor,
              Colors.transparent,
            ),
          ),
        ),
        child: Builder(
          builder: (context) {
            if (widget!.checkboxAlignment == CheckboxAlignment.top) {
              return Padding(
                padding: EdgeInsets.all(valueOrDefault<double>(
                  widget!.innerPadding,
                  0.0,
                )),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          0.0,
                          valueOrDefault<double>(
                            widget!.checkboxTopPadding,
                            0.0,
                          ),
                          8.0,
                          0.0),
                      child: Builder(
                        builder: (context) {
                          if (widget!.isRadioButton == false) {
                            return Container(
                              width: valueOrDefault<double>(
                                widget!.checkboxSize,
                                20.0,
                              ),
                              height: valueOrDefault<double>(
                                widget!.checkboxSize,
                                20.0,
                              ),
                              decoration: BoxDecoration(
                                color: widget!.selectionGroup!
                                        .contains(widget!.itemValue)
                                    ? widget!.checkboxColor
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(4.0),
                                border: Border.all(
                                  color: valueOrDefault<Color>(
                                    widget!.selectionGroup!
                                            .contains(widget!.itemValue)
                                        ? widget!.checkboxColor
                                        : Color(0xFFC5D6E1),
                                    Color(0xFFC5D6E1),
                                  ),
                                  width: 1.0,
                                ),
                              ),
                              child: Icon(
                                Icons.check,
                                color: widget!.selectionGroup!
                                        .contains(widget!.itemValue)
                                    ? Colors.white
                                    : Colors.transparent,
                                size: valueOrDefault<double>(
                                  widget!.checkboxIconSize,
                                  12.0,
                                ),
                              ),
                            );
                          } else {
                            return Container(
                              width: valueOrDefault<double>(
                                widget!.checkboxSize,
                                28.0,
                              ),
                              height: valueOrDefault<double>(
                                widget!.checkboxSize,
                                28.0,
                              ),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: valueOrDefault<Color>(
                                    widget!.selectionGroup
                                                ?.contains(widget!.itemValue) ==
                                            true
                                        ? widget!.checkboxColor
                                        : Color(0xFFC5D6E1),
                                    Color(0xFFC5D6E1),
                                  ),
                                  width: 1.25,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(5.0),
                                child: Container(
                                  width: double.infinity,
                                  height: double.infinity,
                                  decoration: BoxDecoration(
                                    color: widget!.selectionGroup
                                                ?.contains(widget!.itemValue) ==
                                            true
                                        ? widget!.checkboxColor
                                        : Colors.transparent,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (widget!.imageUrl != null &&
                                  widget!.imageUrl != '')
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 8.0, 0.0),
                                  child: Container(
                                    width: valueOrDefault<double>(
                                      widget!.imageSize,
                                      68.0,
                                    ),
                                    height: valueOrDefault<double>(
                                      widget!.imageSize,
                                      68.0,
                                    ),
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      boxShadow: [
                                        BoxShadow(
                                          blurRadius: 4.0,
                                          color: Color(0x33000000),
                                          offset: Offset(
                                            2.0,
                                            2.0,
                                          ),
                                        )
                                      ],
                                      borderRadius: BorderRadius.circular(6.0),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(1.0),
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(6.0),
                                        child: Image.network(
                                          'https://picsum.photos/seed/791/600',
                                          width: 200.0,
                                          height: 200.0,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              if (widget!.checkboxLabel != null &&
                                  widget!.checkboxLabel != '')
                                Text(
                                  valueOrDefault<String>(
                                    widget!.checkboxLabel,
                                    '--',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        package:
                                            'whitelableapp_components_library_zjscap',
                                        fontSize: valueOrDefault<double>(
                                          widget!.labelSize,
                                          14.0,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                            ],
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              if (widget!.checkboxSubLabel != null &&
                                  widget!.checkboxSubLabel != '')
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 8.0, 14.0, 0.0),
                                    child: Text(
                                      valueOrDefault<String>(
                                        widget!.checkboxSubLabel,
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
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.normal,
                                          ),
                                    ),
                                  ),
                                ),
                              if (widget!.showLinkButton == true)
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 8.0, 0.0, 0.0),
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      await widget.onLinkBtnTapAction?.call();
                                    },
                                    child: GradientText(
                                      'Link Button',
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
                                      colors: [
                                        FlutterFlowTheme.of(context)
                                            .buttonPrimary1,
                                        FlutterFlowTheme.of(context)
                                            .buttonPrimary2
                                      ],
                                      gradientDirection: GradientDirection.ttb,
                                      gradientType: GradientType.linear,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            } else if (widget!.checkboxAlignment == CheckboxAlignment.mid) {
              return Padding(
                padding: EdgeInsets.all(valueOrDefault<double>(
                  widget!.innerPadding,
                  0.0,
                )),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          0.0,
                          valueOrDefault<double>(
                            widget!.checkboxTopPadding,
                            0.0,
                          ),
                          8.0,
                          0.0),
                      child: Builder(
                        builder: (context) {
                          if (widget!.isRadioButton == false) {
                            return Container(
                              width: valueOrDefault<double>(
                                widget!.checkboxSize,
                                20.0,
                              ),
                              height: valueOrDefault<double>(
                                widget!.checkboxSize,
                                20.0,
                              ),
                              decoration: BoxDecoration(
                                color: widget!.selectionGroup!
                                        .contains(widget!.itemValue)
                                    ? widget!.checkboxColor
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(4.0),
                                border: Border.all(
                                  color: valueOrDefault<Color>(
                                    widget!.selectionGroup!
                                            .contains(widget!.itemValue)
                                        ? widget!.checkboxColor
                                        : Color(0xFFC5D6E1),
                                    Color(0xFFC5D6E1),
                                  ),
                                  width: 1.0,
                                ),
                              ),
                              child: Icon(
                                Icons.check,
                                color: widget!.selectionGroup!
                                        .contains(widget!.itemValue)
                                    ? Colors.white
                                    : Colors.transparent,
                                size: valueOrDefault<double>(
                                  widget!.checkboxIconSize,
                                  12.0,
                                ),
                              ),
                            );
                          } else {
                            return Container(
                              width: valueOrDefault<double>(
                                widget!.checkboxSize,
                                28.0,
                              ),
                              height: valueOrDefault<double>(
                                widget!.checkboxSize,
                                28.0,
                              ),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: valueOrDefault<Color>(
                                    widget!.selectionGroup
                                                ?.contains(widget!.itemValue) ==
                                            true
                                        ? widget!.checkboxColor
                                        : Color(0xFFC5D6E1),
                                    Color(0xFFC5D6E1),
                                  ),
                                  width: 1.25,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(5.0),
                                child: Container(
                                  width: double.infinity,
                                  height: double.infinity,
                                  decoration: BoxDecoration(
                                    color: widget!.selectionGroup
                                                ?.contains(widget!.itemValue) ==
                                            true
                                        ? widget!.checkboxColor
                                        : Colors.transparent,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (widget!.imageUrl != null &&
                                  widget!.imageUrl != '')
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 8.0, 0.0),
                                  child: Container(
                                    width: valueOrDefault<double>(
                                      widget!.imageSize,
                                      68.0,
                                    ),
                                    height: valueOrDefault<double>(
                                      widget!.imageSize,
                                      68.0,
                                    ),
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      boxShadow: [
                                        BoxShadow(
                                          blurRadius: 4.0,
                                          color: Color(0x33000000),
                                          offset: Offset(
                                            2.0,
                                            2.0,
                                          ),
                                        )
                                      ],
                                      borderRadius: BorderRadius.circular(6.0),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(1.0),
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(6.0),
                                        child: Image.network(
                                          'https://picsum.photos/seed/791/600',
                                          width: 200.0,
                                          height: 200.0,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              if (widget!.checkboxLabel != null &&
                                  widget!.checkboxLabel != '')
                                Text(
                                  valueOrDefault<String>(
                                    widget!.checkboxLabel,
                                    '--',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        package:
                                            'whitelableapp_components_library_zjscap',
                                        fontSize: valueOrDefault<double>(
                                          widget!.labelSize,
                                          14.0,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                            ],
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              if (widget!.checkboxSubLabel != null &&
                                  widget!.checkboxSubLabel != '')
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 8.0, 14.0, 0.0),
                                    child: Text(
                                      valueOrDefault<String>(
                                        widget!.checkboxSubLabel,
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
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.normal,
                                          ),
                                    ),
                                  ),
                                ),
                              if (widget!.showLinkButton == true)
                                GradientText(
                                  'Link Button',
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
                                  colors: [
                                    FlutterFlowTheme.of(context).buttonPrimary1,
                                    FlutterFlowTheme.of(context).buttonPrimary2
                                  ],
                                  gradientDirection: GradientDirection.ttb,
                                  gradientType: GradientType.linear,
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            } else {
              return Padding(
                padding: EdgeInsets.all(valueOrDefault<double>(
                  widget!.innerPadding,
                  0.0,
                )),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          0.0,
                          valueOrDefault<double>(
                            widget!.checkboxTopPadding,
                            0.0,
                          ),
                          8.0,
                          0.0),
                      child: Builder(
                        builder: (context) {
                          if (widget!.isRadioButton == false) {
                            return Container(
                              width: valueOrDefault<double>(
                                widget!.checkboxSize,
                                20.0,
                              ),
                              height: valueOrDefault<double>(
                                widget!.checkboxSize,
                                20.0,
                              ),
                              decoration: BoxDecoration(
                                color: widget!.selectionGroup!
                                        .contains(widget!.itemValue)
                                    ? widget!.checkboxColor
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(4.0),
                                border: Border.all(
                                  color: valueOrDefault<Color>(
                                    widget!.selectionGroup!
                                            .contains(widget!.itemValue)
                                        ? widget!.checkboxColor
                                        : Color(0xFFC5D6E1),
                                    Color(0xFFC5D6E1),
                                  ),
                                  width: 1.0,
                                ),
                              ),
                              child: Icon(
                                Icons.check,
                                color: widget!.selectionGroup!
                                        .contains(widget!.itemValue)
                                    ? Colors.white
                                    : Colors.transparent,
                                size: valueOrDefault<double>(
                                  widget!.checkboxIconSize,
                                  12.0,
                                ),
                              ),
                            );
                          } else {
                            return Container(
                              width: valueOrDefault<double>(
                                widget!.checkboxSize,
                                28.0,
                              ),
                              height: valueOrDefault<double>(
                                widget!.checkboxSize,
                                28.0,
                              ),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: valueOrDefault<Color>(
                                    widget!.selectionGroup
                                                ?.contains(widget!.itemValue) ==
                                            true
                                        ? widget!.checkboxColor
                                        : Color(0xFFC5D6E1),
                                    Color(0xFFC5D6E1),
                                  ),
                                  width: 1.25,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(5.0),
                                child: Container(
                                  width: double.infinity,
                                  height: double.infinity,
                                  decoration: BoxDecoration(
                                    color: widget!.selectionGroup
                                                ?.contains(widget!.itemValue) ==
                                            true
                                        ? widget!.checkboxColor
                                        : Colors.transparent,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (widget!.imageUrl != null &&
                                  widget!.imageUrl != '')
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 8.0, 0.0),
                                  child: Container(
                                    width: valueOrDefault<double>(
                                      widget!.imageSize,
                                      68.0,
                                    ),
                                    height: valueOrDefault<double>(
                                      widget!.imageSize,
                                      68.0,
                                    ),
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      boxShadow: [
                                        BoxShadow(
                                          blurRadius: 4.0,
                                          color: Color(0x33000000),
                                          offset: Offset(
                                            2.0,
                                            2.0,
                                          ),
                                        )
                                      ],
                                      borderRadius: BorderRadius.circular(6.0),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(1.0),
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(6.0),
                                        child: Image.network(
                                          'https://picsum.photos/seed/791/600',
                                          width: 200.0,
                                          height: 200.0,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              if (widget!.checkboxLabel != null &&
                                  widget!.checkboxLabel != '')
                                Text(
                                  valueOrDefault<String>(
                                    widget!.checkboxLabel,
                                    '--',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        package:
                                            'whitelableapp_components_library_zjscap',
                                        fontSize: valueOrDefault<double>(
                                          widget!.labelSize,
                                          14.0,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.normal,
                                      ),
                                ),
                            ],
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              if (widget!.checkboxSubLabel != null &&
                                  widget!.checkboxSubLabel != '')
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 8.0, 14.0, 0.0),
                                    child: Text(
                                      valueOrDefault<String>(
                                        widget!.checkboxSubLabel,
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
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.normal,
                                          ),
                                    ),
                                  ),
                                ),
                              if (widget!.showLinkButton == true)
                                GradientText(
                                  'Link Button',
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
                                  colors: [
                                    FlutterFlowTheme.of(context).buttonPrimary1,
                                    FlutterFlowTheme.of(context).buttonPrimary2
                                  ],
                                  gradientDirection: GradientDirection.ttb,
                                  gradientType: GradientType.linear,
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
