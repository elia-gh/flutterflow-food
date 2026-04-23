import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/headers/a_i_general_header/a_i_general_header_widget.dart';
import '/headers/ai_header_componentv2/ai_header_componentv2_widget.dart';
import '/headers/calendar_header/calendar_header_widget.dart';
import '/headers/general_text_header/general_text_header_widget.dart';
import '/headers/graph_header/graph_header_widget.dart';
import '/headers/popup_header/popup_header_widget.dart';
import '/headers/stepper_progress_header/stepper_progress_header_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'header_test_page_model.dart';
export 'header_test_page_model.dart';

class HeaderTestPageWidget extends StatefulWidget {
  const HeaderTestPageWidget({super.key});

  static String routeName = 'HeaderTestPage';
  static String routePath = '/headerTestPage';
  static void maybeSetRouteName(String? updatedRouteName) =>
      routeName = updatedRouteName ?? routeName;
  static void maybeSetRoutePath(String? updatedRoutePath) =>
      routePath = updatedRoutePath ?? routePath;

  @override
  State<HeaderTestPageWidget> createState() => _HeaderTestPageWidgetState();
}

class _HeaderTestPageWidgetState extends State<HeaderTestPageWidget> {
  late HeaderTestPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HeaderTestPageModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setDarkModeSetting(context, ThemeMode.system);
    });
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).bGPrimary,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 30.0,
            borderWidth: 1.0,
            buttonSize: 60.0,
            icon: Icon(
              Icons.arrow_back_rounded,
              color: Colors.white,
              size: 30.0,
            ),
            onPressed: () async {
              context.pop();
            },
          ),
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
          centerTitle: true,
          elevation: 2.0,
        ),
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  wrapWithModel(
                    model: _model.graphHeaderModel,
                    updateCallback: () => safeSetState(() {}),
                    child: GraphHeaderWidget(
                      headerRichTextSpan1: '90',
                      headerRichTextSpan2: ' BPM',
                      richTextSpan1FontSize: 60.0,
                      richTextSpan1FontColor:
                          FlutterFlowTheme.of(context).textPrimary,
                      richTextSpan2FontSize: 24.0,
                      richTextSpan2FontColor:
                          FlutterFlowTheme.of(context).textPrimary,
                      subtext: 'Excellent & Great Food',
                      subtextFontSize: 14.0,
                      subTextFontColor:
                          FlutterFlowTheme.of(context).textPrimary,
                    ),
                  ),
                  wrapWithModel(
                    model: _model.popupHeaderModel,
                    updateCallback: () => safeSetState(() {}),
                    child: PopupHeaderWidget(
                      headerText: 'Filters',
                      subText: 'Description',
                      headerFontSize: 20.0,
                      headerFontColor: FlutterFlowTheme.of(context).textPrimary,
                      subtextFontSize: 14.0,
                      subtextFontColor:
                          FlutterFlowTheme.of(context).textSecondary,
                      showPrimaryButton: true,
                      showSecondaryButton: true,
                      showTertiaryButton: true,
                      buttonsHeight: 28.0,
                      buttonsFontSize: 14,
                      primaryButtonName: 'Apply',
                      secondaryButtonName: 'Apply',
                      tertiaryButtonName: 'Apply',
                      primaryButtonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('test'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      secondaryButtonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('test'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      tertiaryButtonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('test'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                  wrapWithModel(
                    model: _model.generalTextHeaderModel,
                    updateCallback: () => safeSetState(() {}),
                    child: GeneralTextHeaderWidget(
                      header:
                          'Welcome to your journal, Melanie! Welcome to your journal, Melanie!',
                      subtext: dateTimeFormat("jm", getCurrentTimestamp),
                      headerFontSize: 23.0,
                      headerFontColor: FlutterFlowTheme.of(context).textPrimary,
                      subtextFontSize: 16.0,
                      subtextFontColor:
                          FlutterFlowTheme.of(context).textSecondary,
                    ),
                  ),
                  wrapWithModel(
                    model: _model.stepperProgressHeaderModel,
                    updateCallback: () => safeSetState(() {}),
                    child: StepperProgressHeaderWidget(
                      showLeftButton: true,
                      showRightButton: true,
                      showHeaderText: true,
                      showSubtext: true,
                      headerText: 'Heading',
                      subtext: 'Subtext',
                      headerTextFontSize: 18.0,
                      headerTextFontColor:
                          FlutterFlowTheme.of(context).textPrimary,
                      subtextFontSize: 14.0,
                      subtextFontColor:
                          FlutterFlowTheme.of(context).textSecondary,
                      leftButtonIcon: Icon(
                        Icons.arrow_back_ios_rounded,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 12.0,
                      ),
                      rightButtonIcon: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 12.0,
                      ),
                      buttonsSize: 44.0,
                      isLeftButtonDisabled: false,
                      isRightButtonDisabled: false,
                      stepperStepCount: 10,
                      stepperCurrentStep: _model.currentStep,
                      stepperActiveGradientColor1:
                          FlutterFlowTheme.of(context).buttonPrimary1,
                      stepperActiveGradientColor2:
                          FlutterFlowTheme.of(context).buttonPrimary2,
                      stepperInactiveColor: FlutterFlowTheme.of(context).barBg,
                      stepperWidth: MediaQuery.sizeOf(context).width,
                      stepperHeight: 15.0,
                      stepperBorderRadius: 100.0,
                      leftButtonAction: () async {
                        _model.currentStep = _model.currentStep + -1;
                        safeSetState(() {});
                      },
                      rightButtonAction: () async {
                        _model.currentStep = _model.currentStep + 1;
                        safeSetState(() {});
                      },
                    ),
                  ),
                  wrapWithModel(
                    model: _model.aIGeneralHeaderModel1,
                    updateCallback: () => safeSetState(() {}),
                    child: AIGeneralHeaderWidget(
                      isAiHeader: true,
                      showLeftButton: false,
                      showCenterButton: false,
                      showRightButton: false,
                      showBlueButton: false,
                      headerText: 'from ',
                      gradientHeaderText: 'AI Analysis',
                      subtext: 'good morning',
                      headerTextFontColor: Color(0xFFB6BCD3),
                      subtextFontColor:
                          FlutterFlowTheme.of(context).textPrimary,
                      buttonsDiameter: 44.0,
                      leftButtonIcon: Icon(
                        Icons.arrow_back_ios_rounded,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 12.0,
                      ),
                      centerButtonIcon: FaIcon(
                        FontAwesomeIcons.search,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 12.0,
                      ),
                      rightButtonIcon: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 12.0,
                      ),
                      blueButtonIcon: FaIcon(
                        FontAwesomeIcons.play,
                        color: FlutterFlowTheme.of(context).info,
                        size: 9.0,
                      ),
                      isLeftButtonDisabled: false,
                      isCenterButtonDisabled: false,
                      isRightButtonDisabled: false,
                      isBlueButtonDisabled: false,
                      headerTextFontSize: 14.0,
                      gradientHeaderTextFontSize: 14.0,
                      subtextFontSize: 16.0,
                      aiBubbleSize: 44.0,
                      isAiBubbleWoman: false,
                      isAutoAnimateAiBubble: true,
                      showListViewToggleBtn: false,
                      isListView: false,
                      leftButtonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('Test'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      centerButtonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('Test'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      rightButtonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('Test'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      blueButtonAction: () async {},
                      gridListViewToggleAction: () async {},
                    ),
                  ),
                  wrapWithModel(
                    model: _model.aIGeneralHeaderModel2,
                    updateCallback: () => safeSetState(() {}),
                    child: AIGeneralHeaderWidget(
                      isAiHeader: true,
                      showLeftButton: true,
                      showCenterButton: true,
                      showRightButton: true,
                      showBlueButton: false,
                      headerText: 'from ',
                      gradientHeaderText: 'AI Analysis',
                      subtext: 'good morning',
                      headerTextFontColor: Color(0xFFB6BCD3),
                      subtextFontColor:
                          FlutterFlowTheme.of(context).textPrimary,
                      buttonsDiameter: 44.0,
                      leftButtonIcon: Icon(
                        Icons.arrow_back_ios_rounded,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 12.0,
                      ),
                      centerButtonIcon: FaIcon(
                        FontAwesomeIcons.search,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 12.0,
                      ),
                      rightButtonIcon: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 12.0,
                      ),
                      blueButtonIcon: FaIcon(
                        FontAwesomeIcons.play,
                        color: FlutterFlowTheme.of(context).info,
                        size: 9.0,
                      ),
                      isLeftButtonDisabled: false,
                      isCenterButtonDisabled: false,
                      isRightButtonDisabled: false,
                      isBlueButtonDisabled: false,
                      headerTextFontSize: 14.0,
                      gradientHeaderTextFontSize: 14.0,
                      subtextFontSize: 16.0,
                      aiBubbleSize: 44.0,
                      isAiBubbleWoman: false,
                      isAutoAnimateAiBubble: true,
                      showListViewToggleBtn: false,
                      isListView: false,
                      leftButtonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('Test'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      centerButtonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('Test'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      rightButtonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('Test'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      blueButtonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('test'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      gridListViewToggleAction: () async {},
                    ),
                  ),
                  wrapWithModel(
                    model: _model.aIGeneralHeaderModel3,
                    updateCallback: () => safeSetState(() {}),
                    child: AIGeneralHeaderWidget(
                      isAiHeader: true,
                      showLeftButton: true,
                      showCenterButton: false,
                      showRightButton: true,
                      showBlueButton: true,
                      headerText: 'from ',
                      gradientHeaderText: 'AI Analysis',
                      subtext: 'good morning',
                      headerTextFontColor: Color(0xFFB6BCD3),
                      subtextFontColor:
                          FlutterFlowTheme.of(context).textPrimary,
                      buttonsDiameter: 44.0,
                      leftButtonIcon: Icon(
                        Icons.arrow_back_ios_rounded,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 12.0,
                      ),
                      centerButtonIcon: FaIcon(
                        FontAwesomeIcons.search,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 12.0,
                      ),
                      rightButtonIcon: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 12.0,
                      ),
                      blueButtonIcon: FaIcon(
                        FontAwesomeIcons.play,
                        color: FlutterFlowTheme.of(context).info,
                        size: 9.0,
                      ),
                      isLeftButtonDisabled: false,
                      isCenterButtonDisabled: false,
                      isRightButtonDisabled: false,
                      isBlueButtonDisabled: false,
                      headerTextFontSize: 14.0,
                      gradientHeaderTextFontSize: 14.0,
                      subtextFontSize: 16.0,
                      aiBubbleSize: 44.0,
                      isAiBubbleWoman: true,
                      isAutoAnimateAiBubble: true,
                      showListViewToggleBtn: false,
                      isListView: false,
                      leftButtonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('Test'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      centerButtonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('Test'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      rightButtonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('Test'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      blueButtonAction: () async {},
                      gridListViewToggleAction: () async {},
                    ),
                  ),
                  wrapWithModel(
                    model: _model.aIGeneralHeaderModel4,
                    updateCallback: () => safeSetState(() {}),
                    child: AIGeneralHeaderWidget(
                      isAiHeader: true,
                      showLeftButton: true,
                      showCenterButton: false,
                      showRightButton: false,
                      showBlueButton: false,
                      headerText: 'from ',
                      gradientHeaderText: 'AI Analysis',
                      subtext: 'good morning',
                      headerTextFontColor: Color(0xFFB6BCD3),
                      subtextFontColor:
                          FlutterFlowTheme.of(context).textPrimary,
                      buttonsDiameter: 44.0,
                      leftButtonIcon: Icon(
                        Icons.arrow_back_ios_rounded,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 12.0,
                      ),
                      centerButtonIcon: FaIcon(
                        FontAwesomeIcons.search,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 12.0,
                      ),
                      rightButtonIcon: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 12.0,
                      ),
                      blueButtonIcon: FaIcon(
                        FontAwesomeIcons.play,
                        color: FlutterFlowTheme.of(context).info,
                        size: 9.0,
                      ),
                      isLeftButtonDisabled: false,
                      isCenterButtonDisabled: false,
                      isRightButtonDisabled: false,
                      isBlueButtonDisabled: false,
                      headerTextFontSize: 14.0,
                      gradientHeaderTextFontSize: 14.0,
                      subtextFontSize: 14.0,
                      aiBubbleSize: 44.0,
                      isAiBubbleWoman: true,
                      isAutoAnimateAiBubble: true,
                      showListViewToggleBtn: false,
                      isListView: false,
                      leftButtonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('Test'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      centerButtonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('Test'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      rightButtonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('Test'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      blueButtonAction: () async {},
                      gridListViewToggleAction: () async {},
                    ),
                  ),
                  wrapWithModel(
                    model: _model.aIGeneralHeaderModel5,
                    updateCallback: () => safeSetState(() {}),
                    child: AIGeneralHeaderWidget(
                      isAiHeader: true,
                      showLeftButton: true,
                      showCenterButton: false,
                      showRightButton: true,
                      showBlueButton: false,
                      headerText: 'from ',
                      gradientHeaderText: 'Precision Nutrition AI',
                      subtext:
                          'This is an excellent choice!\nYou can eat often, every day.',
                      headerTextFontColor: Color(0xFFB6BCD3),
                      subtextFontColor:
                          FlutterFlowTheme.of(context).textPrimary,
                      buttonsDiameter: 44.0,
                      leftButtonIcon: Icon(
                        Icons.arrow_back_ios_rounded,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 12.0,
                      ),
                      centerButtonIcon: null,
                      rightButtonIcon: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 12.0,
                      ),
                      blueButtonIcon: null,
                      isLeftButtonDisabled: false,
                      isCenterButtonDisabled: false,
                      isRightButtonDisabled: false,
                      isBlueButtonDisabled: false,
                      headerTextFontSize: 14.0,
                      gradientHeaderTextFontSize: 14.0,
                      subtextFontSize: 16.0,
                      aiBubbleSize: 44.0,
                      isAiBubbleWoman: true,
                      isAutoAnimateAiBubble: true,
                      showListViewToggleBtn: false,
                      isListView: false,
                      leftButtonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('Test'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      centerButtonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('Test'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      rightButtonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('Test'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      blueButtonAction: () async {},
                      gridListViewToggleAction: () async {},
                    ),
                  ),
                  wrapWithModel(
                    model: _model.calendarHeaderModel,
                    updateCallback: () => safeSetState(() {}),
                    child: CalendarHeaderWidget(
                      text: 'MON, 8 DEC',
                      textFontSize: 16.0,
                      textFontColor: FlutterFlowTheme.of(context).textPrimary,
                      leftButtonSize: 36.0,
                      leftButtonIcon: Icon(
                        Icons.arrow_back_ios_rounded,
                        color: FlutterFlowTheme.of(context).gray800,
                        size: 16.0,
                      ),
                      rightButtonSize: 36.0,
                      rightButtonIcon: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: FlutterFlowTheme.of(context).gray800,
                        size: 16.0,
                      ),
                    ),
                  ),
                  wrapWithModel(
                    model: _model.aIGeneralHeaderModel6,
                    updateCallback: () => safeSetState(() {}),
                    child: AIGeneralHeaderWidget(
                      isAiHeader: false,
                      showLeftButton: true,
                      showCenterButton: true,
                      showRightButton: true,
                      showBlueButton: false,
                      headerText: 'Heading',
                      gradientHeaderText: 'AI Analysis',
                      subtext: 'subtext',
                      headerTextFontColor:
                          FlutterFlowTheme.of(context).textPrimary,
                      subtextFontColor:
                          FlutterFlowTheme.of(context).secondaryText,
                      buttonsDiameter: 44.0,
                      leftButtonIcon: Icon(
                        Icons.arrow_back_ios_rounded,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 12.0,
                      ),
                      centerButtonIcon: FaIcon(
                        FontAwesomeIcons.search,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 12.0,
                      ),
                      rightButtonIcon: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 12.0,
                      ),
                      blueButtonIcon: null,
                      isLeftButtonDisabled: false,
                      isCenterButtonDisabled: false,
                      isRightButtonDisabled: false,
                      isBlueButtonDisabled: false,
                      headerTextFontSize: 18.0,
                      gradientHeaderTextFontSize: 14.0,
                      subtextFontSize: 12.0,
                      aiBubbleSize: 44.0,
                      isAiBubbleWoman: true,
                      isAutoAnimateAiBubble: false,
                      showListViewToggleBtn: false,
                      isListView: false,
                      leftButtonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('Test'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      centerButtonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('Test'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      rightButtonAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('Test'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(alertDialogContext),
                                    child: Text('Ok'),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      blueButtonAction: () async {},
                      gridListViewToggleAction: () async {},
                    ),
                  ),
                  wrapWithModel(
                    model: _model.aiHeaderComponentv2Model,
                    updateCallback: () => safeSetState(() {}),
                    child: AiHeaderComponentv2Widget(
                      lottieurl:
                          'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/whitelableapp-components-library-zjscap/assets/n4kkj6ms18j0/Animation_-_1750993236842.json',
                      isListView: false,
                      isRegularHeader: false,
                      subText: 'Exercise Library',
                      headerAI: 'From ',
                      headerAIGradient: 'AI Analysis',
                      showGridListButton: true,
                      btnDiameter: 44.0,
                      btnBorderColor: FlutterFlowTheme.of(context).gray400,
                      btnInnerPadding: 5.0,
                      btnColor: Colors.white,
                      leftButtonAction: () async {},
                      centerButtonAction: () async {},
                      rightButtonAction: () async {},
                      gridListButtonAction: () async {},
                      playButtonAction: () async {},
                    ),
                  ),
                  Text(
                    'Hello World',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          letterSpacing: 0.0,
                        ),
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
