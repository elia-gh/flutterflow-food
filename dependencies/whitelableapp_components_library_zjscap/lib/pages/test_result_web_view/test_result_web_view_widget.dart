import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_web_view.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/headers/ai_header_componentv2/ai_header_componentv2_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'test_result_web_view_model.dart';
export 'test_result_web_view_model.dart';

class TestResultWebViewWidget extends StatefulWidget {
  const TestResultWebViewWidget({
    super.key,
    this.headerDescription,
    this.headerTitle,
    this.webviewURL,
    this.isAIBubbleWomen,
  });

  final String? headerDescription;
  final String? headerTitle;
  final String? webviewURL;
  final bool? isAIBubbleWomen;

  static String routeName = 'TestResultWebView';
  static String routePath = '/testResultWebView';
  static void maybeSetRouteName(String? updatedRouteName) =>
      routeName = updatedRouteName ?? routeName;
  static void maybeSetRoutePath(String? updatedRoutePath) =>
      routePath = updatedRoutePath ?? routePath;

  @override
  State<TestResultWebViewWidget> createState() =>
      _TestResultWebViewWidgetState();
}

class _TestResultWebViewWidgetState extends State<TestResultWebViewWidget> {
  late TestResultWebViewModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TestResultWebViewModel());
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
        body: SafeArea(
          top: true,
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
              image: DecorationImage(
                fit: BoxFit.fill,
                image: Image.asset(
                  'packages/whitelableapp_components_library_zjscap/assets/images/DarkmodBG.png',
                ).image,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Padding(
                  padding: EdgeInsets.all(16.0),
                  child: wrapWithModel(
                    model: _model.aiHeaderComponentv2Model,
                    updateCallback: () => safeSetState(() {}),
                    child: AiHeaderComponentv2Widget(
                      isListView: false,
                      isRegularHeader: false,
                      subText: widget!.headerDescription,
                      headerAI: 'From ',
                      headerAIGradient: widget!.headerTitle,
                      showGridListButton: false,
                      btnDiameter: 44.0,
                      btnBorderColor:
                          FlutterFlowTheme.of(context).buttonSecondary,
                      btnInnerPadding: 5.0,
                      btnColor:
                          FlutterFlowTheme.of(context).secondaryBackground,
                      leftButtonnIcon: Icon(
                        Icons.arrow_back_ios_rounded,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 16.0,
                      ),
                      isAiBubbleWoman: widget!.isAIBubbleWomen,
                      leftButtonAction: () async {
                        context.safePop();
                      },
                      centerButtonAction: () async {},
                      rightButtonAction: () async {},
                      gridListButtonAction: () async {},
                      playButtonAction: () async {},
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(16.0),
                  child: FlutterFlowWebView(
                    content: widget!.webviewURL!,
                    bypass: true,
                    width: MediaQuery.sizeOf(context).width * 1.0,
                    height: MediaQuery.sizeOf(context).height * 0.82,
                    verticalScroll: true,
                    horizontalScroll: false,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
