import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/progress_bar/slider_progress_bar/slider_progress_bar_widget.dart';
import '/progress_bar/slider_progress_bar_with_label/slider_progress_bar_with_label_widget.dart';
import '/progress_bar/stepper_progress_bar/stepper_progress_bar_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'progress_bar_test_page_model.dart';
export 'progress_bar_test_page_model.dart';

class ProgressBarTestPageWidget extends StatefulWidget {
  const ProgressBarTestPageWidget({super.key});

  static String routeName = 'ProgressBarTestPage';
  static String routePath = '/progressBarTestPage';
  static void maybeSetRouteName(String? updatedRouteName) =>
      routeName = updatedRouteName ?? routeName;
  static void maybeSetRoutePath(String? updatedRoutePath) =>
      routePath = updatedRoutePath ?? routePath;

  @override
  State<ProgressBarTestPageWidget> createState() =>
      _ProgressBarTestPageWidgetState();
}

class _ProgressBarTestPageWidgetState extends State<ProgressBarTestPageWidget> {
  late ProgressBarTestPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProgressBarTestPageModel());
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
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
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
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                wrapWithModel(
                  model: _model.sliderProgressBarModel,
                  updateCallback: () => safeSetState(() {}),
                  child: SliderProgressBarWidget(
                    initialValue: 0.0,
                    minimumValue: 0.0,
                    maximumValue: 10.0,
                    activeColor: FlutterFlowTheme.of(context).buttonPrimary1,
                    inactiveColor: Colors.transparent,
                    numDivisions: 0,
                  ),
                ),
                wrapWithModel(
                  model: _model.sliderProgressBarWithLabelModel,
                  updateCallback: () => safeSetState(() {}),
                  child: SliderProgressBarWithLabelWidget(
                    initialValue: 0.0,
                    minValue: 0.0,
                    maxValue: 10.0,
                    activeColor: FlutterFlowTheme.of(context).buttonPrimary1,
                    leftLabel: 'It sucked',
                    leftLabelFontSize: 12.0,
                    leftLabelFontColor:
                        FlutterFlowTheme.of(context).secondaryText,
                    rightLabel: 'Awesome',
                    rightLabelFontSize: 12.0,
                    rightLabelFontColor:
                        FlutterFlowTheme.of(context).secondaryText,
                  ),
                ),
                wrapWithModel(
                  model: _model.stepperProgressBarModel,
                  updateCallback: () => safeSetState(() {}),
                  child: StepperProgressBarWidget(
                    stepCount: 8,
                    currentStep: 2,
                    activeGradientColor1:
                        FlutterFlowTheme.of(context).buttonPrimary1,
                    activeGradientColor2:
                        FlutterFlowTheme.of(context).buttonPrimary2,
                    inactiveColor: FlutterFlowTheme.of(context).barBg,
                    width: 300.0,
                    height: 15.0,
                    borderRadius: 100.0,
                  ),
                ),
              ].divide(SizedBox(height: 16.0)),
            ),
          ),
        ),
      ),
    );
  }
}
