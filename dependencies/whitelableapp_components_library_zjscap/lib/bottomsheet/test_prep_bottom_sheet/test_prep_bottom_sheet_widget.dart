import '/buttons/icon_button/icon_button_widget.dart';
import '/buttons/primary_button_gradient_tri_color/primary_button_gradient_tri_color_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:styled_divider/styled_divider.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'test_prep_bottom_sheet_model.dart';
export 'test_prep_bottom_sheet_model.dart';

class TestPrepBottomSheetWidget extends StatefulWidget {
  const TestPrepBottomSheetWidget({
    super.key,
    this.label,
    this.subLabel,
    this.buttonName,
    this.onTap,
    this.buttonRoundTopIcon,
    this.buttonRoundBottomIcon,
    this.prepareDescription,
    this.prepareList,
    this.instructionStepsList,
    String? startButtonLabel,
    this.startUrl,
  }) : this.startButtonLabel = startButtonLabel ?? 'Start';

  final String? label;
  final String? subLabel;
  final String? buttonName;
  final Future Function()? onTap;
  final Widget? buttonRoundTopIcon;
  final Widget? buttonRoundBottomIcon;
  final String? prepareDescription;
  final List<String>? prepareList;
  final List<String>? instructionStepsList;
  final String startButtonLabel;
  final String? startUrl;

  @override
  State<TestPrepBottomSheetWidget> createState() =>
      _TestPrepBottomSheetWidgetState();
}

class _TestPrepBottomSheetWidgetState extends State<TestPrepBottomSheetWidget> {
  late TestPrepBottomSheetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TestPrepBottomSheetModel());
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
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 8.0),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 64.0,
                height: 4.0,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      FlutterFlowTheme.of(context).bGPopupGradientTop,
                      FlutterFlowTheme.of(context).bGPopupGradientBottom
                    ],
                    stops: [0.0, 1.0],
                    begin: AlignmentDirectional(0.0, -1.0),
                    end: AlignmentDirectional(0, 1.0),
                  ),
                  borderRadius: BorderRadius.circular(50.0),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 375.0,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                FlutterFlowTheme.of(context).bGPopupGradientTop,
                FlutterFlowTheme.of(context).bGPopupGradientBottom
              ],
              stops: [0.0, 1.0],
              begin: AlignmentDirectional(0.0, -1.0),
              end: AlignmentDirectional(0, 1.0),
            ),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.0),
              topRight: Radius.circular(16.0),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            wrapWithModel(
                              model: _model.iconButtonModel1,
                              updateCallback: () => safeSetState(() {}),
                              child: IconButtonWidget(
                                buttonDiameter: 44.0,
                                borderColor: Color(0x33C9A687),
                                innerPadding: 6.2,
                                isGradient: true,
                                buttonIcon: widget!.buttonRoundTopIcon,
                                gradientColor1: FlutterFlowTheme.of(context)
                                    .pageGradientTop,
                                gradientColor2: Color(0xFFFFEAAE),
                                isDisabled: true,
                                gradientAngleDegrees: 90.0,
                                onTapAction: () async {},
                              ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                SizedBox(
                                  height: 208.0,
                                  child: StyledVerticalDivider(
                                    width: 44.0,
                                    thickness: 1.0,
                                    color: FlutterFlowTheme.of(context)
                                        .pageGradientTop,
                                    lineStyle: DividerLineStyle.dashed,
                                  ),
                                ),
                              ],
                            ),
                            wrapWithModel(
                              model: _model.iconButtonModel2,
                              updateCallback: () => safeSetState(() {}),
                              child: IconButtonWidget(
                                buttonDiameter: 44.0,
                                borderColor: Color(0x33C9A687),
                                innerPadding: 6.2,
                                isGradient: true,
                                buttonIcon: widget!.buttonRoundBottomIcon,
                                gradientColor1: Color(0xFFCF9D0A),
                                gradientColor2: Color(0xFFFFEAAE),
                                isDisabled: false,
                                gradientAngleDegrees: 90.0,
                                onTapAction: () async {},
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Container(
                              decoration: BoxDecoration(),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        valueOrDefault<String>(
                                          widget!.label,
                                          'Prepare',
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.montserrat(
                                                fontWeight: FontWeight.w500,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              fontSize: 20.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          valueOrDefault<String>(
                                            widget!.prepareDescription,
                                            'Prepare for the test by gathering your equipment and getting dressed in form fitting clothing ',
                                          ),
                                          textAlign: TextAlign.start,
                                          style: FlutterFlowTheme.of(context)
                                              .labelMedium
                                              .override(
                                                fontFamily: 'SF Pro Display',
                                                package:
                                                    'whitelableapp_components_library_zjscap',
                                                color: Color(0xCCFFFFFF),
                                                fontSize: 16.0,
                                                letterSpacing: 0.0,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        8.0, 0.0, 0.0, 0.0),
                                    child: Builder(
                                      builder: (context) {
                                        final prepareListData =
                                            widget!.prepareList?.toList() ?? [];

                                        return Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: List.generate(
                                              prepareListData.length,
                                              (prepareListDataIndex) {
                                            final prepareListDataItem =
                                                prepareListData[
                                                    prepareListDataIndex];
                                            return Expanded(
                                              child: Container(
                                                decoration: BoxDecoration(),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  8.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Container(
                                                        width: 3.0,
                                                        height: 3.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              Color(0xCCFFFFFF),
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      child: Text(
                                                        valueOrDefault<String>(
                                                          prepareListDataItem,
                                                          'Prepare for the test by gathering your equipment and getting dressed in form fitting clothing ',
                                                        ),
                                                        textAlign:
                                                            TextAlign.start,
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .labelMedium
                                                            .override(
                                                              fontFamily:
                                                                  'SF Pro Display',
                                                              package:
                                                                  'whitelableapp_components_library_zjscap',
                                                              color: Color(
                                                                  0xCCFFFFFF),
                                                              fontSize: 16.0,
                                                              letterSpacing:
                                                                  0.0,
                                                            ),
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 8.0)),
                                                ),
                                              ),
                                            );
                                          }).divide(SizedBox(height: 8.0)),
                                        );
                                      },
                                    ),
                                  ),
                                ].divide(SizedBox(height: 16.0)),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          valueOrDefault<String>(
                                            widget!.subLabel,
                                            'Instructions',
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.montserrat(
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                fontSize: 20.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w500,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Expanded(
                                          child: Container(
                                            decoration: BoxDecoration(),
                                            child: Builder(
                                              builder: (context) {
                                                final instructionStepData =
                                                    widget!.instructionStepsList
                                                            ?.toList() ??
                                                        [];

                                                return Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  children: List.generate(
                                                      instructionStepData
                                                          .length,
                                                      (instructionStepDataIndex) {
                                                    final instructionStepDataItem =
                                                        instructionStepData[
                                                            instructionStepDataIndex];
                                                    return Expanded(
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            valueOrDefault<
                                                                String>(
                                                              '${valueOrDefault<String>(
                                                                (instructionStepDataIndex +
                                                                        1)
                                                                    .toString(),
                                                                '1',
                                                              )}. ',
                                                              '1. ',
                                                            ),
                                                            textAlign:
                                                                TextAlign.start,
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelMedium
                                                                .override(
                                                                  fontFamily:
                                                                      'SF Pro Display',
                                                                  package:
                                                                      'whitelableapp_components_library_zjscap',
                                                                  color: Color(
                                                                      0xCCFFFFFF),
                                                                  fontSize:
                                                                      16.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                ),
                                                          ),
                                                          Expanded(
                                                            child: Text(
                                                              valueOrDefault<
                                                                  String>(
                                                                instructionStepDataItem,
                                                                'Visit the website below and tap to start and watch the video',
                                                              ),
                                                              textAlign:
                                                                  TextAlign
                                                                      .start,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .labelMedium
                                                                  .override(
                                                                    fontFamily:
                                                                        'SF Pro Display',
                                                                    package:
                                                                        'whitelableapp_components_library_zjscap',
                                                                    color: Color(
                                                                        0xCCFFFFFF),
                                                                    fontSize:
                                                                        16.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                  ),
                                                            ),
                                                          ),
                                                        ].divide(SizedBox(
                                                            width: 4.0)),
                                                      ),
                                                    );
                                                  }).divide(
                                                      SizedBox(height: 8.0)),
                                                );
                                              },
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ].divide(SizedBox(height: 16.0)),
                                ),
                              ),
                            ),
                          ].divide(SizedBox(height: 24.0)),
                        ),
                      ),
                    ].divide(SizedBox(width: 24.0)),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      wrapWithModel(
                        model: _model.primaryButtonGradientTriColorModel,
                        updateCallback: () => safeSetState(() {}),
                        child: PrimaryButtonGradientTriColorWidget(
                          buttonWidth: MediaQuery.sizeOf(context).width * 0.85,
                          buttonHeight: 44.0,
                          buttonName: valueOrDefault<String>(
                            widget!.startButtonLabel,
                            'Click here to start',
                          ),
                          isDisabled: false,
                          buttonFontSize: 16,
                          color1: Color(0xFF8B681E),
                          color2: Color(0xFFC3A152),
                          gradientAngle: 135.0,
                          textColor: FlutterFlowTheme.of(context).textPrimary,
                          color3: Color(0xFF8B681E),
                          onTap: () async {
                            await widget.onTap?.call();
                          },
                        ),
                      ),
                    ],
                  ),
                ].divide(SizedBox(height: 24.0)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
