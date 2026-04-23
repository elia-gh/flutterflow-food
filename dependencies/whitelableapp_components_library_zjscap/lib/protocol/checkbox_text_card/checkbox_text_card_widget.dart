import '/buttons/link_button/secondary_link_button/secondary_link_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'checkbox_text_card_model.dart';
export 'checkbox_text_card_model.dart';

class CheckboxTextCardWidget extends StatefulWidget {
  const CheckboxTextCardWidget({
    super.key,
    double? borderRadius,
    this.label,
    this.description,
    Color? labelcolor,
    Color? descriptionColor,
    Color? containerbgcolor,
    Color? containerbordercolor,
    double? innerPadding,
    this.innerBorderRadius,
    this.linkTitle,
    this.linkAction,
    bool? checkboxInitialValue,
    this.onCardTapAction,
    this.checkBoxColor,
    this.onToggleOn,
    this.onToggleOff,
    this.containerHeight,
    this.containerWidth,
    this.checkboxBorderColor,
    this.containerbggradientcolorright,
    this.containerbggradientcolorleft,
  })  : this.borderRadius = borderRadius ?? 18.0,
        this.labelcolor = labelcolor ?? const Color(0xFF182248),
        this.descriptionColor = descriptionColor ?? const Color(0xFF607495),
        this.containerbgcolor = containerbgcolor ?? Colors.white,
        this.containerbordercolor =
            containerbordercolor ?? const Color(0x4DFFFFFF),
        this.innerPadding = innerPadding ?? 8.0,
        this.checkboxInitialValue = checkboxInitialValue ?? false;

  final double borderRadius;
  final String? label;
  final String? description;
  final Color labelcolor;
  final Color descriptionColor;
  final Color containerbgcolor;
  final Color containerbordercolor;
  final double innerPadding;
  final double? innerBorderRadius;
  final String? linkTitle;
  final Future Function()? linkAction;
  final bool checkboxInitialValue;
  final Future Function()? onCardTapAction;
  final Color? checkBoxColor;
  final Future Function()? onToggleOn;
  final Future Function()? onToggleOff;
  final double? containerHeight;
  final double? containerWidth;
  final Color? checkboxBorderColor;
  final Color? containerbggradientcolorright;
  final Color? containerbggradientcolorleft;

  @override
  State<CheckboxTextCardWidget> createState() => _CheckboxTextCardWidgetState();
}

class _CheckboxTextCardWidgetState extends State<CheckboxTextCardWidget> {
  late CheckboxTextCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CheckboxTextCardModel());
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
              color: FlutterFlowTheme.of(context).dropShadowS2,
              offset: Offset(
                2.0,
                2.0,
              ),
              spreadRadius: 0.0,
            )
          ],
          borderRadius: BorderRadius.circular(valueOrDefault<double>(
            widget!.borderRadius,
            18.0,
          )),
          shape: BoxShape.rectangle,
          border: Border.all(
            color: valueOrDefault<Color>(
              widget!.containerbordercolor,
              FlutterFlowTheme.of(context).strokePrimary,
            ),
            width: 2.0,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(valueOrDefault<double>(
            widget!.innerPadding,
            6.0,
          )),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  valueOrDefault<Color>(
                    widget!.containerbggradientcolorleft,
                    FlutterFlowTheme.of(context).bGCardPrimary1,
                  ),
                  valueOrDefault<Color>(
                    widget!.containerbggradientcolorright,
                    FlutterFlowTheme.of(context).bGCardPrimary2,
                  )
                ],
                stops: [0.0, 1.0],
                begin: AlignmentDirectional(-1.0, 0.0),
                end: AlignmentDirectional(1.0, 0),
              ),
              borderRadius: BorderRadius.circular(valueOrDefault<double>(
                widget!.innerBorderRadius,
                16.0,
              )),
              border: Border.all(
                color: FlutterFlowTheme.of(context).strokePrimary,
                width: 2.0,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Theme(
                        data: ThemeData(
                          checkboxTheme: CheckboxThemeData(
                            visualDensity: VisualDensity.compact,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6.0),
                            ),
                          ),
                          unselectedWidgetColor: valueOrDefault<Color>(
                            widget!.checkboxBorderColor,
                            FlutterFlowTheme.of(context).checkboxStroke,
                          ),
                        ),
                        child: Checkbox(
                          value: _model.checkboxValue ??=
                              widget!.checkboxInitialValue,
                          onChanged: (newValue) async {
                            safeSetState(
                                () => _model.checkboxValue = newValue!);
                            if (newValue!) {
                              await widget.onToggleOn?.call();
                              _model.isChecked = true;
                              safeSetState(() {});
                            } else {
                              await widget.onToggleOff?.call();
                              _model.isChecked = false;
                              safeSetState(() {});
                            }
                          },
                          side: (valueOrDefault<Color>(
                                    widget!.checkboxBorderColor,
                                    FlutterFlowTheme.of(context).checkboxStroke,
                                  ) !=
                                  null)
                              ? BorderSide(
                                  width: 2,
                                  color: valueOrDefault<Color>(
                                    widget!.checkboxBorderColor,
                                    FlutterFlowTheme.of(context).checkboxStroke,
                                  )!,
                                )
                              : null,
                          activeColor: valueOrDefault<Color>(
                            widget!.checkBoxColor,
                            FlutterFlowTheme.of(context).buttonPrimary1,
                          ),
                          checkColor: FlutterFlowTheme.of(context).info,
                        ),
                      ),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              valueOrDefault<String>(
                                widget!.label,
                                'Clean out your pantry',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: valueOrDefault<Color>(
                                      widget!.labelcolor,
                                      FlutterFlowTheme.of(context).textPrimary,
                                    ),
                                    letterSpacing: 0.0,
                                  ),
                            ),
                            Text(
                              valueOrDefault<String>(
                                widget!.description,
                                'Take out all the foods that you know aren’t good for you – processed foods, junk foods and give them to someone else who needs them. That way you’re removing your temptations and helping out someone in need at the same time.',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: valueOrDefault<Color>(
                                      widget!.descriptionColor,
                                      FlutterFlowTheme.of(context)
                                          .textSecondary,
                                    ),
                                    letterSpacing: 0.0,
                                  ),
                            ),
                            if (_model.isChecked)
                              wrapWithModel(
                                model: _model.secondaryLinkButtonModel,
                                updateCallback: () => safeSetState(() {}),
                                child: SecondaryLinkButtonWidget(
                                  buttonName: valueOrDefault<String>(
                                    widget!.linkTitle,
                                    'Well done!',
                                  ),
                                  isDisabled: false,
                                  buttonFontSize: 14,
                                  buttonTextColor:
                                      FlutterFlowTheme.of(context).success,
                                  onTap: () async {},
                                ),
                              ),
                          ].divide(SizedBox(height: 8.0)),
                        ),
                      ),
                    ].divide(SizedBox(width: 10.0)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
