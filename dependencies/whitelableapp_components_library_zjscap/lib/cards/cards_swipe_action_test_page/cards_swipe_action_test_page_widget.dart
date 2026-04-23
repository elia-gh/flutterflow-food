import '/cards/cardcomponents/item_slider_button/item_slider_button_widget.dart';
import '/cards/cardcomponents/slidable_list_item/slidable_list_item_widget.dart';
import '/cards/medium_list_card/medium_list_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'cards_swipe_action_test_page_model.dart';
export 'cards_swipe_action_test_page_model.dart';

class CardsSwipeActionTestPageWidget extends StatefulWidget {
  const CardsSwipeActionTestPageWidget({super.key});

  static String routeName = 'CardsSwipeActionTestPage';
  static String routePath = '/cardsSwipeActionTestPage';
  static void maybeSetRouteName(String? updatedRouteName) =>
      routeName = updatedRouteName ?? routeName;
  static void maybeSetRoutePath(String? updatedRoutePath) =>
      routePath = updatedRoutePath ?? routePath;

  @override
  State<CardsSwipeActionTestPageWidget> createState() =>
      _CardsSwipeActionTestPageWidgetState();
}

class _CardsSwipeActionTestPageWidgetState
    extends State<CardsSwipeActionTestPageWidget> {
  late CardsSwipeActionTestPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CardsSwipeActionTestPageModel());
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
        backgroundColor: Color(0xFFDDEBFD),
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          automaticallyImplyLeading: true,
          title: InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () async {
              setDarkModeSetting(context, ThemeMode.dark);
            },
            child: Text(
              'Cards Swipe Action',
              style: FlutterFlowTheme.of(context).headlineMedium.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    color: Colors.white,
                    fontSize: 22.0,
                    letterSpacing: 0.0,
                  ),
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
                  Align(
                    alignment: AlignmentDirectional(-1.0, 0.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 12.0),
                      child: Text(
                        'Swipe both side',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      wrapWithModel(
                        model: _model.slidableListItemModel1,
                        updateCallback: () => safeSetState(() {}),
                        child: SlidableListItemWidget(
                          frontButton1Width: 100.0,
                          reatButton1Width: 100.0,
                          sliderInnerBGColor: Color(0xFFE3F0FB),
                          rearButton2Width: 100.0,
                          frontButton2Width: 100.0,
                          has2ndButton: true,
                          rearButton1OnTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('Tap rear button1'),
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
                          frontButton1OnTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('Tap front button1'),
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
                          rearButton2TapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('rear button 2 tap'),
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
                          frontButton2TapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('front button 2 tap'),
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
                          content: () => MediumListCardWidget(
                            type: 'exercise',
                            imageSize: 84.0,
                            imageRadius: 12.0,
                            image:
                                'https://images.unsplash.com/photo-1718633587101-77b9e0634be1?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxMHx8ZHVtYmJlbGwlMjBleGVyY2lzZXxlbnwwfHx8fDE3NTA3NDM1MzZ8MA&ixlib=rb-4.1.0&q=80&w=1080',
                            itemName: 'Single Arm Row',
                            reps: 6,
                            duration: 10,
                            rest: 30,
                            percentageValue: 87.0,
                            screenBackground: Color(0xFFDDEBFD),
                            onFavouriteTapAction: () async {},
                            onMoreTapAction: () async {},
                            onSettingsTapAction: () async {},
                            onCardTapAction: () async {},
                          ),
                          rearButton1: () => ItemSliderButtonWidget(
                            icon: Icon(
                              Icons.refresh,
                              color: FlutterFlowTheme.of(context).iconSecondary,
                              size: 24.0,
                            ),
                            label: 'Replace',
                            fontCololr:
                                FlutterFlowTheme.of(context).secondaryText,
                            fontSize: 14.0,
                          ),
                          frontButton1: () => ItemSliderButtonWidget(
                            icon: Icon(
                              Icons.highlight_off,
                              color: FlutterFlowTheme.of(context).iconSecondary,
                              size: 24.0,
                            ),
                            label: 'Remove',
                            fontCololr:
                                FlutterFlowTheme.of(context).secondaryText,
                            fontSize: 14.0,
                          ),
                          rearButton2: () => ItemSliderButtonWidget(
                            icon: Icon(
                              Icons.notes_sharp,
                              color: FlutterFlowTheme.of(context).iconSecondary,
                              size: 24.0,
                            ),
                            label: 'Replace 2',
                            fontCololr:
                                FlutterFlowTheme.of(context).secondaryText,
                            fontSize: 14.0,
                          ),
                          frontButton2: () => ItemSliderButtonWidget(
                            icon: Icon(
                              Icons.female_sharp,
                              color: FlutterFlowTheme.of(context).iconSecondary,
                              size: 24.0,
                            ),
                            label: 'Test 2',
                            fontCololr:
                                FlutterFlowTheme.of(context).secondaryText,
                            fontSize: 14.0,
                          ),
                        ),
                      ),
                      wrapWithModel(
                        model: _model.slidableListItemModel2,
                        updateCallback: () => safeSetState(() {}),
                        child: SlidableListItemWidget(
                          frontButton1Width:
                              MediaQuery.sizeOf(context).width - 120,
                          reatButton1Width:
                              MediaQuery.sizeOf(context).width - 120,
                          sliderInnerBGColor: Color(0xFFE3F0FB),
                          has2ndButton: false,
                          rearButton1OnTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('Tap rear button1'),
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
                          frontButton1OnTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('Tap front button1'),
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
                          rearButton2TapAction: () async {},
                          frontButton2TapAction: () async {},
                          content: () => MediumListCardWidget(
                            type: 'exercise',
                            imageSize: 84.0,
                            imageRadius: 12.0,
                            image:
                                'https://images.unsplash.com/photo-1718633587101-77b9e0634be1?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxMHx8ZHVtYmJlbGwlMjBleGVyY2lzZXxlbnwwfHx8fDE3NTA3NDM1MzZ8MA&ixlib=rb-4.1.0&q=80&w=1080',
                            itemName: 'Single Arm Row',
                            reps: 6,
                            duration: 10,
                            rest: 30,
                            percentageValue: 87.0,
                            screenBackground: Color(0xFFDDEBFD),
                            onFavouriteTapAction: () async {},
                            onMoreTapAction: () async {},
                            onSettingsTapAction: () async {},
                            onCardTapAction: () async {},
                          ),
                          rearButton1: () => ItemSliderButtonWidget(
                            icon: Icon(
                              Icons.refresh,
                              color: FlutterFlowTheme.of(context).iconSecondary,
                              size: 24.0,
                            ),
                            label: 'Replace',
                            fontCololr:
                                FlutterFlowTheme.of(context).secondaryText,
                            fontSize: 14.0,
                          ),
                          frontButton1: () => ItemSliderButtonWidget(
                            icon: Icon(
                              Icons.highlight_off,
                              color: FlutterFlowTheme.of(context).iconSecondary,
                              size: 24.0,
                            ),
                            label: 'Remove',
                            fontCololr:
                                FlutterFlowTheme.of(context).secondaryText,
                            fontSize: 14.0,
                          ),
                        ),
                      ),
                    ].divide(SizedBox(height: 12.0)),
                  ),
                  Align(
                    alignment: AlignmentDirectional(-1.0, 0.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 12.0),
                      child: Text(
                        'Show LEFT action only',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                  ),
                  wrapWithModel(
                    model: _model.slidableListItemModel3,
                    updateCallback: () => safeSetState(() {}),
                    child: SlidableListItemWidget(
                      frontButton1Width: 100.0,
                      sliderInnerBGColor: Color(0xFFE3F0FB),
                      has2ndButton: false,
                      rearButton1OnTapAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('Tap rear button1'),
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
                      frontButton1OnTapAction: () async {},
                      rearButton2TapAction: () async {},
                      frontButton2TapAction: () async {},
                      content: () => MediumListCardWidget(
                        type: 'exercise',
                        imageSize: 84.0,
                        imageRadius: 12.0,
                        image:
                            'https://images.unsplash.com/photo-1718633587101-77b9e0634be1?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxMHx8ZHVtYmJlbGwlMjBleGVyY2lzZXxlbnwwfHx8fDE3NTA3NDM1MzZ8MA&ixlib=rb-4.1.0&q=80&w=1080',
                        itemName: 'Single Arm Row',
                        reps: 6,
                        duration: 10,
                        rest: 30,
                        percentageValue: 87.0,
                        screenBackground: Color(0xFFDDEBFD),
                        onFavouriteTapAction: () async {},
                        onMoreTapAction: () async {},
                        onSettingsTapAction: () async {},
                        onCardTapAction: () async {},
                      ),
                      frontButton1: () => ItemSliderButtonWidget(
                        icon: Icon(
                          FFIcons.kcircleXIcon,
                          color: FlutterFlowTheme.of(context).iconSecondary,
                          size: 16.0,
                        ),
                        label: 'Remove',
                        fontCololr: FlutterFlowTheme.of(context).textSecondary,
                        fontSize: 14.0,
                      ),
                    ),
                  ),
                  Align(
                    alignment: AlignmentDirectional(-1.0, 0.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 12.0),
                      child: Text(
                        'Show RIGHT action only',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                  ),
                  wrapWithModel(
                    model: _model.slidableListItemModel4,
                    updateCallback: () => safeSetState(() {}),
                    child: SlidableListItemWidget(
                      reatButton1Width: 100.0,
                      sliderInnerBGColor: Color(0xFFE3F0FB),
                      has2ndButton: false,
                      rearButton1OnTapAction: () async {},
                      frontButton1OnTapAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('Tap front button1'),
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
                      rearButton2TapAction: () async {},
                      frontButton2TapAction: () async {},
                      content: () => MediumListCardWidget(
                        type: 'exercise',
                        imageSize: 84.0,
                        imageRadius: 12.0,
                        image:
                            'https://images.unsplash.com/photo-1718633587101-77b9e0634be1?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxMHx8ZHVtYmJlbGwlMjBleGVyY2lzZXxlbnwwfHx8fDE3NTA3NDM1MzZ8MA&ixlib=rb-4.1.0&q=80&w=1080',
                        itemName: 'Single Arm Row',
                        reps: 6,
                        duration: 10,
                        rest: 30,
                        percentageValue: 87.0,
                        screenBackground: Color(0xFFDDEBFD),
                        onFavouriteTapAction: () async {},
                        onMoreTapAction: () async {},
                        onSettingsTapAction: () async {},
                        onCardTapAction: () async {},
                      ),
                      rearButton1: () => ItemSliderButtonWidget(
                        icon: Icon(
                          Icons.refresh,
                          color: FlutterFlowTheme.of(context).iconSecondary,
                          size: 24.0,
                        ),
                        label: 'Replace',
                        fontCololr: FlutterFlowTheme.of(context).secondaryText,
                        fontSize: 14.0,
                      ),
                    ),
                  ),
                ].addToEnd(SizedBox(height: 50.0)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
