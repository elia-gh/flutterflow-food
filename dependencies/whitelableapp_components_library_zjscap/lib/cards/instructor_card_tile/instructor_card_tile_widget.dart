import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'instructor_card_tile_model.dart';
export 'instructor_card_tile_model.dart';

class InstructorCardTileWidget extends StatefulWidget {
  const InstructorCardTileWidget({
    super.key,
    double? imageSize,
    double? imageRadius,
    required this.image,
    this.name,
    this.onCardTapAction,
    this.role,
    this.qualifications,
    bool? checkBoxInitialValue,
    this.checkBoxColor,
    this.checkBoxBorderColor,
    this.onToggleOn,
    this.onToggleOff,
    bool? showRadioButton,
  })  : this.imageSize = imageSize ?? 64.0,
        this.imageRadius = imageRadius ?? 6.0,
        this.checkBoxInitialValue = checkBoxInitialValue ?? false,
        this.showRadioButton = showRadioButton ?? false;

  final double imageSize;
  final double imageRadius;
  final String? image;

  /// 	Full name (e.g., Dr Cam McDonald)
  final String? name;

  final Future Function()? onCardTapAction;

  /// 	Role/specialty (e.g., Nutrition)
  final String? role;

  /// 	Degrees/titles (e.g., PhD, MSc., BSc.)
  final String? qualifications;

  final bool checkBoxInitialValue;
  final Color? checkBoxColor;
  final Color? checkBoxBorderColor;
  final Future Function()? onToggleOn;
  final Future Function()? onToggleOff;
  final bool showRadioButton;

  @override
  State<InstructorCardTileWidget> createState() =>
      _InstructorCardTileWidgetState();
}

class _InstructorCardTileWidgetState extends State<InstructorCardTileWidget> {
  late InstructorCardTileModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => InstructorCardTileModel());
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
              color: FlutterFlowTheme.of(context).grey200,
              offset: Offset(
                2.0,
                2.0,
              ),
            )
          ],
          gradient: LinearGradient(
            colors: [
              FlutterFlowTheme.of(context).cardBg,
              FlutterFlowTheme.of(context).bGCardPrimary2
            ],
            stops: [0.0, 1.0],
            begin: AlignmentDirectional(0.0, 1.0),
            end: AlignmentDirectional(0, -1.0),
          ),
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: FlutterFlowTheme.of(context).strokePrimary,
            width: 2.0,
          ),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(8.0, 8.0, 16.0, 8.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: valueOrDefault<double>(
                  widget!.imageSize,
                  64.0,
                ),
                height: valueOrDefault<double>(
                  widget!.imageSize,
                  64.0,
                ),
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 4.0,
                      color: Color(0x33000000),
                      offset: Offset(
                        2.0,
                        6.0,
                      ),
                    )
                  ],
                  shape: BoxShape.circle,
                ),
                child: Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Stack(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    children: [
                      ClipOval(
                        child: Container(
                          width: 64.0,
                          height: 64.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: FlutterFlowTheme.of(context)
                                  .secondaryBackground,
                              width: 1.0,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(1.0),
                        child: ClipRRect(
                          borderRadius:
                              BorderRadius.circular(valueOrDefault<double>(
                            widget!.imageRadius,
                            100.0,
                          )),
                          child: Image.network(
                            valueOrDefault<String>(
                              widget!.image,
                              'https://qodeinteractive.com/qi-blocks-for-gutenberg/wp-content/uploads/2021/03/team-image-13.jpg',
                            ),
                            width: 63.0,
                            height: 63.0,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            valueOrDefault<String>(
                              widget!.name,
                              'Dr. Cam McDonald',
                            ).maybeHandleOverflow(
                              maxChars: 50,
                              replacement: '…',
                            ),
                            maxLines: 1,
                            style: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color:
                                      FlutterFlowTheme.of(context).textPrimary,
                                  fontSize: 16.0,
                                  letterSpacing: 0.0,
                                  lineHeight: 1.5,
                                ),
                          ),
                        ),
                        if (widget!.showRadioButton == true)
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
                                widget!.checkBoxBorderColor,
                                FlutterFlowTheme.of(context).strokeSecondary,
                              ),
                            ),
                            child: Checkbox(
                              value: _model.checkboxValue ??=
                                  widget!.checkBoxInitialValue,
                              onChanged: (newValue) async {
                                safeSetState(
                                    () => _model.checkboxValue = newValue!);
                                if (newValue!) {
                                  await widget.onToggleOn?.call();
                                } else {
                                  await widget.onToggleOff?.call();
                                }
                              },
                              side: (valueOrDefault<Color>(
                                        widget!.checkBoxBorderColor,
                                        FlutterFlowTheme.of(context)
                                            .strokeSecondary,
                                      ) !=
                                      null)
                                  ? BorderSide(
                                      width: 2,
                                      color: valueOrDefault<Color>(
                                        widget!.checkBoxBorderColor,
                                        FlutterFlowTheme.of(context)
                                            .strokeSecondary,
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
                      ].divide(SizedBox(width: 4.0)),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          valueOrDefault<String>(
                            widget!.role,
                            'Nutrition',
                          ).maybeHandleOverflow(
                            maxChars: 20,
                            replacement: '…',
                          ),
                          maxLines: 1,
                          style: FlutterFlowTheme.of(context)
                              .customTextStyle4
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color:
                                    FlutterFlowTheme.of(context).textSecondary,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.normal,
                                lineHeight: 1.5,
                              ),
                        ),
                        Expanded(
                          child: Text(
                            valueOrDefault<String>(
                              widget!.qualifications,
                              'PhD, Msc., BSc.',
                            ).maybeHandleOverflow(
                              maxChars: 30,
                              replacement: '…',
                            ),
                            maxLines: 1,
                            style: FlutterFlowTheme.of(context)
                                .customTextStyle4
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: FlutterFlowTheme.of(context)
                                      .textSecondary,
                                  fontSize: 12.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.normal,
                                ),
                          ),
                        ),
                      ].divide(SizedBox(width: 10.0)),
                    ),
                  ].divide(SizedBox(height: 6.0)),
                ),
              ),
            ].divide(SizedBox(width: 14.0)),
          ),
        ),
      ),
    );
  }
}
