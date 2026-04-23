import '/cards/card_with_badge/card_with_badge_widget.dart';
import '/cards/media_card/media_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/inputs/calendar_field/calendar_field_widget.dart';
import '/inputs/dropdown/dropdown_widget.dart';
import '/inputs/text_field_password/text_field_password_widget.dart';
import '/inputs/textfield/textfield_widget.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'testtitle_model.dart';
export 'testtitle_model.dart';

class TesttitleWidget extends StatefulWidget {
  const TesttitleWidget({super.key});

  static String routeName = 'testtitle';
  static String routePath = '/testtitle';
  static void maybeSetRouteName(String? updatedRouteName) =>
      routeName = updatedRouteName ?? routeName;
  static void maybeSetRoutePath(String? updatedRoutePath) =>
      routePath = updatedRoutePath ?? routePath;

  @override
  State<TesttitleWidget> createState() => _TesttitleWidgetState();
}

class _TesttitleWidgetState extends State<TesttitleWidget> {
  late TesttitleModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TesttitleModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          automaticallyImplyLeading: false,
          title: Text(
            'Page Title',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  fontFamily: 'SF Pro Display',
                  package: 'whitelableapp_components_library_zjscap',
                  color: Colors.white,
                  fontSize: 22.0,
                  letterSpacing: 0.0,
                ),
          ),
          actions: [],
          centerTitle: false,
          elevation: 2.0,
        ),
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Builder(
                    builder: (context) {
                      final testlist = FFAppState().sampleSelection.toList();

                      return Column(
                        mainAxisSize: MainAxisSize.max,
                        children:
                            List.generate(testlist.length, (testlistIndex) {
                          final testlistItem = testlist[testlistIndex];
                          return Container(
                            width: double.infinity,
                            height: 45.0,
                            child: custom_widgets.CustomAudioPlayerV2(
                              width: double.infinity,
                              height: 45.0,
                              audioUrl:
                                  'https://filesamples.com/samples/audio/mp3/sample3.mp3',
                              durationFontColor:
                                  FlutterFlowTheme.of(context).textPrimary,
                              iconColor: Color(0xFF343330),
                              iconSize: 14.0,
                              waveColor:
                                  FlutterFlowTheme.of(context).buttonPrimary2,
                              idleColor:
                                  FlutterFlowTheme.of(context).iconSecondary,
                              barWidth: 3.0,
                              barGap: 5.0,
                              verticalInset: 12.0,
                              buttonSize: 44.0,
                              buttonBgColor:
                                  FlutterFlowTheme.of(context).bGPrimary,
                              buttonShadowColor:
                                  FlutterFlowTheme.of(context).dropShadowS2,
                              buttonBorderColor:
                                  FlutterFlowTheme.of(context).strokeSecondary,
                            ),
                          );
                        }),
                      );
                    },
                  ),
                  Builder(
                    builder: (context) {
                      final testList = getJsonField(
                        FFAppState().mediaTestData,
                        r'''$.data''',
                      ).toList();

                      return Column(
                        mainAxisSize: MainAxisSize.max,
                        children:
                            List.generate(testList.length, (testListIndex) {
                          final testListItem = testList[testListIndex];
                          return MediaCardWidget(
                            key: Key(
                                'Keya5h_${testListIndex}_of_${testList.length}'),
                            itemName: 'The Title',
                            description:
                                'Hi Melanie! Today is all about fuelling your body and mind. What you consume becomes the building blocks of your body so the better your foods, the stronger your body! But not all foods are made equal and a superfood for one person might be a super pain for you... Find out more in today\'s FOOD-theme video!',
                            urlPath: getJsonField(
                              testListItem,
                              r'''$.attachment''',
                            ),
                            attachmentType: getJsonField(
                              testListItem,
                              r'''$.attachment_type''',
                            ).toString(),
                            itemNameFontSize: 18.0,
                            descriptionFontSize: 14.0,
                            timeFontSize: 12.0,
                            linkButtonFontSize: 16,
                            itemNameFontColor:
                                FlutterFlowTheme.of(context).textSecondary,
                            descriptionFontColor:
                                FlutterFlowTheme.of(context).secondaryText,
                            timeColor:
                                FlutterFlowTheme.of(context).secondaryText,
                            timeIcon: FaIcon(
                              FontAwesomeIcons.clock,
                              color: FlutterFlowTheme.of(context).iconSecondary,
                              size: 12.0,
                            ),
                            timeText: dateTimeFormat("jm", getCurrentTimestamp),
                            linkButtonName: 'Check These out',
                            showLinkButton: false,
                            onCardTapAction: () async {},
                            onLinkButtonTapAction: () async {},
                            contentRightSideIconAction: () async {},
                            pdfOnTap: () async {},
                          );
                        }).divide(SizedBox(height: 16.0)),
                      );
                    },
                  ),
                  wrapWithModel(
                    model: _model.textfieldModel,
                    updateCallback: () => safeSetState(() {}),
                    child: TextfieldWidget(
                      hintText: 'Enter ',
                      hintTextSize: 16.0,
                      hintTextColor: FlutterFlowTheme.of(context).secondaryText,
                      initialValueTextColor:
                          FlutterFlowTheme.of(context).textPrimary,
                      onChange: () async {},
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Expanded(
                        child: wrapWithModel(
                          model: _model.dropdownModel,
                          updateCallback: () => safeSetState(() {}),
                          child: DropdownWidget(
                            hintText: 'My Goals',
                            textSize: 16.0,
                            textColor: FlutterFlowTheme.of(context).textPrimary,
                            icon: FaIcon(
                              FontAwesomeIcons.angleDown,
                              color: FlutterFlowTheme.of(context).iconPrimary,
                              size: 16.0,
                            ),
                            selectionList: _model.selection,
                          ),
                        ),
                      ),
                      Expanded(
                        child: wrapWithModel(
                          model: _model.calendarFieldModel,
                          updateCallback: () => safeSetState(() {}),
                          child: CalendarFieldWidget(
                            hintText: 'Today, Nov 30',
                            hintTextSize: 16.0,
                            hintTextColor:
                                FlutterFlowTheme.of(context).textPrimary,
                            icon: Icon(
                              FFIcons.kcalendarBlank,
                              color: FlutterFlowTheme.of(context).iconPrimary,
                              size: 16.0,
                            ),
                            onTap: () async {},
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: double.infinity,
                    height: MediaQuery.sizeOf(context).height * 0.2,
                    child: custom_widgets.CupertinoWheelPicker(
                      width: double.infinity,
                      height: MediaQuery.sizeOf(context).height * 0.2,
                      initialIndex: 1,
                      items: FFAppState().sampleSelection,
                      fontSize: 23.0,
                      fontColor: Color(0xFF333333),
                      bgColor: Colors.transparent,
                      fontFamily: 'SF Pro Display',
                      onSelected: (selectedValue) async {
                        _model.selectedValue = selectedValue;
                        safeSetState(() {});
                      },
                    ),
                  ),
                  Text(
                    valueOrDefault<String>(
                      _model.selectedValue,
                      '--',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          fontSize: 18.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  wrapWithModel(
                    model: _model.cardWithBadgeModel,
                    updateCallback: () => safeSetState(() {}),
                    child: CardWithBadgeWidget(
                      title: 'test',
                      description: 'test',
                      titleFontSizeIfList: 14.0,
                      titleFontSize: 14.0,
                      descriptionFontSize: 14.0,
                      dateFontSize: 14.0,
                      titleFontColor: FlutterFlowTheme.of(context).primaryText,
                      descriptionFontColor:
                          FlutterFlowTheme.of(context).secondaryText,
                      dateColor: FlutterFlowTheme.of(context).secondaryText,
                      dateIcon: Icon(
                        FFIcons.kcalendarBlank,
                        color: FlutterFlowTheme.of(context).primaryText,
                        size: 14.0,
                      ),
                      badgeText: 'tesr',
                      badgeTextColor: FlutterFlowTheme.of(context).primary,
                      isListview: false,
                      isDescriptionHTMLViewer: true,
                      date: getCurrentTimestamp,
                      onCardTapAction: () async {},
                    ),
                  ),
                  wrapWithModel(
                    model: _model.textFieldPasswordModel,
                    updateCallback: () => safeSetState(() {}),
                    child: TextFieldPasswordWidget(
                      textSize: 16.0,
                      textColor: FlutterFlowTheme.of(context).primaryText,
                      labelText: 'Password',
                      labelTextColor:
                          FlutterFlowTheme.of(context).secondaryText,
                      isBGGradient: false,
                      isEdit: true,
                      onChange: () async {},
                    ),
                  ),
                  Lottie.asset(
                    'packages/whitelableapp_components_library_zjscap/assets/jsons/yellow_bubble_v003.json',
                    width: 200.0,
                    height: 200.0,
                    fit: BoxFit.contain,
                    animate: true,
                  ),
                ].divide(SizedBox(height: 16.0)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
