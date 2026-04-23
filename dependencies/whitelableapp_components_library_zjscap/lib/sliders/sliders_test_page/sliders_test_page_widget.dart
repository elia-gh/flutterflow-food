import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/sliders/emoji_slider/emoji_slider_widget.dart';
import '/sliders/emoji_slider_v2/emoji_slider_v2_widget.dart';
import '/sliders/emoji_slider_v3/emoji_slider_v3_widget.dart';
import '/sliders/ruler_slider/ruler_slider_widget.dart';
import '/sliders/slider/slider_widget.dart';
import '/sliders/slider_v2/slider_v2_widget.dart';
import '/sliders/time_slider/time_slider_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'sliders_test_page_model.dart';
export 'sliders_test_page_model.dart';

class SlidersTestPageWidget extends StatefulWidget {
  const SlidersTestPageWidget({super.key});

  static String routeName = 'SlidersTestPage';
  static String routePath = '/slidersTestPage';
  static void maybeSetRouteName(String? updatedRouteName) =>
      routeName = updatedRouteName ?? routeName;
  static void maybeSetRoutePath(String? updatedRoutePath) =>
      routePath = updatedRoutePath ?? routePath;

  @override
  State<SlidersTestPageWidget> createState() => _SlidersTestPageWidgetState();
}

class _SlidersTestPageWidgetState extends State<SlidersTestPageWidget> {
  late SlidersTestPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SlidersTestPageModel());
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
          automaticallyImplyLeading: true,
          title: Text(
            'Sliders',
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
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    wrapWithModel(
                      model: _model.sliderModel,
                      updateCallback: () => safeSetState(() {}),
                      child: SliderWidget(
                        containerBGColor: Colors.white,
                        containerRadius: 12.0,
                        containerBorderColor:
                            FlutterFlowTheme.of(context).gray300,
                        innerPadding: 16.0,
                        label: 'How are you feeling, Melanie?',
                        labeSize: 16.0,
                      ),
                    ),
                    wrapWithModel(
                      model: _model.emojiSliderModel,
                      updateCallback: () => safeSetState(() {}),
                      child: EmojiSliderWidget(
                        containerBGColor: Colors.white,
                        containerRadius: 12.0,
                        containerBorderColor: Color(0xFFC5D6E1),
                        innerPadding: 16.0,
                        label: 'How are you feeling, Melanie?',
                        labeSize: 16.0,
                      ),
                    ),
                    wrapWithModel(
                      model: _model.emojiSliderV2Model,
                      updateCallback: () => safeSetState(() {}),
                      child: EmojiSliderV2Widget(
                        containerBGColor: Colors.white,
                        containerRadius: 12.0,
                        containerBorderColor:
                            FlutterFlowTheme.of(context).gray300,
                        innerPadding: 16.0,
                        label: 'How are you feeling, Melanie?',
                        labeSize: 16.0,
                      ),
                    ),
                    wrapWithModel(
                      model: _model.emojiSliderV3Model,
                      updateCallback: () => safeSetState(() {}),
                      child: EmojiSliderV3Widget(
                        containerBGColor: Colors.white,
                        containerRadius: 12.0,
                        containerBorderColor:
                            FlutterFlowTheme.of(context).gray300,
                        innerPadding: 16.0,
                        label: 'How are you feeling, Melani?',
                        labeSize: 16.0,
                      ),
                    ),
                    wrapWithModel(
                      model: _model.timeSliderModel,
                      updateCallback: () => safeSetState(() {}),
                      child: TimeSliderWidget(
                        containerBGColor: Colors.white,
                        containerRadius: 12.0,
                        containerBorderColor:
                            FlutterFlowTheme.of(context).gray300,
                        innerPadding: 16.0,
                        label: 'How are you feeling, Melani?',
                        labeSize: 16.0,
                      ),
                    ),
                    wrapWithModel(
                      model: _model.rulerSliderModel,
                      updateCallback: () => safeSetState(() {}),
                      child: RulerSliderWidget(
                        containerBGColor: Colors.white,
                        containerRadius: 12.0,
                        containerBorderColor:
                            FlutterFlowTheme.of(context).gray300,
                        innerPadding: 16.0,
                        label: 'Forehead',
                        callbackAction: () async {},
                      ),
                    ),
                    wrapWithModel(
                      model: _model.sliderV2Model,
                      updateCallback: () => safeSetState(() {}),
                      child: SliderV2Widget(
                        containerBGColor: Colors.white,
                        containerRadius: 12.0,
                        containerBorderColor:
                            FlutterFlowTheme.of(context).gray300,
                        innerPadding: 16.0,
                        label: 'How are  you feeling, Melanie?',
                        labeSize: 16.0,
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.0, 0.0),
                      child: Text(
                        'NOTE:\n\nEmoji & time sliders returns value from 1-5\nRuler slider ranges from 14-45',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: FlutterFlowTheme.of(context).textSecondary,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.normal,
                              fontStyle: FontStyle.italic,
                            ),
                      ),
                    ),
                  ]
                      .divide(SizedBox(height: 12.0))
                      .addToStart(SizedBox(height: 24.0))
                      .addToEnd(SizedBox(height: 40.0)),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
