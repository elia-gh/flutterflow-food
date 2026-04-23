import '/cards/collection_cards/collection_cards_widget.dart';
import '/cards/column_card/column_card_widget.dart';
import '/cards/dashboard_card/dashboard_card_widget.dart';
import '/cards/food_card/food_card_widget.dart';
import '/cards/large_food_single_card/large_food_single_card_widget.dart';
import '/cards/medium_list_card/medium_list_card_widget.dart';
import '/cards/notification_card/notification_card_widget.dart';
import '/cards/small_list_card/small_list_card_widget.dart';
import '/cards/stats_card/stats_card_widget.dart';
import '/fitness/workout_medium_list_cards/workout_medium_list_cards_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/random_data_util.dart' as random_data;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'cards_test_page_model.dart';
export 'cards_test_page_model.dart';

class CardsTestPageWidget extends StatefulWidget {
  const CardsTestPageWidget({super.key});

  static String routeName = 'CardsTestPage';
  static String routePath = '/cardsTestPage';
  static void maybeSetRouteName(String? updatedRouteName) =>
      routeName = updatedRouteName ?? routeName;
  static void maybeSetRoutePath(String? updatedRoutePath) =>
      routePath = updatedRoutePath ?? routePath;

  @override
  State<CardsTestPageWidget> createState() => _CardsTestPageWidgetState();
}

class _CardsTestPageWidgetState extends State<CardsTestPageWidget> {
  late CardsTestPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CardsTestPageModel());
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
          title: Text(
            'Cards',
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
                  Align(
                    alignment: AlignmentDirectional(-1.0, 0.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 0.0),
                      child: Text(
                        'Small list',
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
                    model: _model.smallListCardModel1,
                    updateCallback: () => safeSetState(() {}),
                    child: SmallListCardWidget(
                      cardLabel: 'Avocado',
                      cardImage:
                          'https://images.unsplash.com/photo-1523049673857-eb18f1d7b578?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxfHxhdm9jYWRvfGVufDB8fHx8MTc1MDczMzE1OXww&ixlib=rb-4.1.0&q=80&w=1080',
                      percentageValue: -1.0,
                      description: '',
                      quantity: '1 large',
                      minutes: '20 minutes',
                      calories: '48 Kcal',
                      foodStatus: 'Excellent',
                      onCardTapAction: () async {
                        await showDialog(
                          context: context,
                          builder: (alertDialogContext) {
                            return WebViewAware(
                              child: AlertDialog(
                                content: Text('Card tapped'),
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
                    model: _model.smallListCardModel2,
                    updateCallback: () => safeSetState(() {}),
                    child: SmallListCardWidget(
                      cardLabel: '2 large ripe Avocados',
                      cardImage:
                          'https://images.unsplash.com/photo-1523049673857-eb18f1d7b578?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxfHxhdm9jYWRvfGVufDB8fHx8MTc1MDczMzE1OXww&ixlib=rb-4.1.0&q=80&w=1080',
                      percentageValue: 87.0,
                      description: 'This is a sample description',
                      quantity: '',
                      minutes: '',
                      calories: '',
                      foodStatus: 'Excellent',
                      onCardTapAction: () async {},
                    ),
                  ),
                  Align(
                    alignment: AlignmentDirectional(-1.0, 0.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 12.0),
                      child: Text(
                        'Medium Large list',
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
                        model: _model.mediumListCardModel1,
                        updateCallback: () => safeSetState(() {}),
                        child: MediumListCardWidget(
                          type: 'foodlist',
                          imageSize: 64.0,
                          imageRadius: 6.0,
                          image:
                              'https://images.unsplash.com/photo-1614336215203-05a588f74627?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHw2fHxicm9jY29saXxlbnwwfHx8fDE3NTA3NDI5Njd8MA&ixlib=rb-4.1.0&q=80&w=1080',
                          itemName: 'Dino Kale or Lacianto',
                          foodStatus: 'Excellent',
                          reps: 2,
                          duration: 4,
                          rest: 5,
                          percentageValue: 87.0,
                          screenBackground: Color(0xFFDDEBFD),
                          onFavouriteTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('Tap on settings favourite'),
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
                          onMoreTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('Tap on more'),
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
                          onSettingsTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('Tap on settings'),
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
                          onCardTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('Card tapped'),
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
                        model: _model.mediumListCardModel2,
                        updateCallback: () => safeSetState(() {}),
                        child: MediumListCardWidget(
                          type: 'exerciselibrary',
                          imageSize: 84.0,
                          imageRadius: 8.0,
                          image:
                              'https://images.unsplash.com/photo-1614336215203-05a588f74627?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHw2fHxicm9jY29saXxlbnwwfHx8fDE3NTA3NDI5Njd8MA&ixlib=rb-4.1.0&q=80&w=1080',
                          itemName: 'Dino Kale or Lacianto',
                          foodStatus: 'Excellent',
                          percentageValue: 87.0,
                          screenBackground: Color(0xFFDDEBFD),
                          onFavouriteTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('Tap on settings favourite'),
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
                          onMoreTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('Tap on more'),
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
                          onSettingsTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('Tap on settings'),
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
                          onCardTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('Card tapped'),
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
                        model: _model.mediumListCardModel3,
                        updateCallback: () => safeSetState(() {}),
                        child: MediumListCardWidget(
                          type: 'exercise',
                          imageSize: 84.0,
                          imageRadius: 8.0,
                          image:
                              'https://images.unsplash.com/photo-1718633587101-77b9e0634be1?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxMHx8ZHVtYmJlbGwlMjBleGVyY2lzZXxlbnwwfHx8fDE3NTA3NDM1MzZ8MA&ixlib=rb-4.1.0&q=80&w=1080',
                          itemName: 'Single Arm Row',
                          foodStatus: '',
                          reps: 6,
                          duration: 10,
                          rest: 30,
                          percentageValue: 87.0,
                          screenBackground: Color(0xFFDDEBFD),
                          onFavouriteTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('Tap on settings favourite'),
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
                          onMoreTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('Tap on more'),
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
                          onSettingsTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('Tap on settings'),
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
                          onCardTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('Card tapped'),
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
                        model: _model.mediumListCardModel4,
                        updateCallback: () => safeSetState(() {}),
                        child: MediumListCardWidget(
                          type: 'client',
                          imageSize: 84.0,
                          imageRadius: 8.0,
                          image:
                              'https://images.unsplash.com/photo-1580489944761-15a19d654956?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwzfHxmZW1hbGUlMjBmYWNlfGVufDB8fHx8MTc1MDc0NDcwN3ww&ixlib=rb-4.1.0&q=80&w=1080',
                          itemName: 'Name/Title',
                          foodStatus: '',
                          reps: 9,
                          duration: 15,
                          rest: 20,
                          percentageValue: 87.0,
                          screenBackground: Color(0xFFDDEBFD),
                          onFavouriteTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('Tap on settings favourite'),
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
                          onMoreTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('Tap on more'),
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
                          onSettingsTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('Tap on settings'),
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
                          onCardTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('Card tapped'),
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
                        model: _model.foodCardModel,
                        updateCallback: () => safeSetState(() {}),
                        child: FoodCardWidget(
                          imageSize: 70.0,
                          imageRadius: 10.0,
                          image:
                              'https://images.unsplash.com/photo-1614336215203-05a588f74627?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHw2fHxicm9jY29saXxlbnwwfHx8fDE3NTA3NDI5Njd8MA&ixlib=rb-4.1.0&q=80&w=1080',
                          itemName: 'Brocolli',
                          foodStatus: 'Excellent',
                          progressValue: 1.0,
                          onFavouriteTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('tapped favourite'),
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
                          onCardTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('tapped card'),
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
                        model: _model.workoutMediumListCardsModel,
                        updateCallback: () => safeSetState(() {}),
                        child: WorkoutMediumListCardsWidget(
                          containerBGColor: Color(0xFFF5FBFF),
                          containerRadius: 12.0,
                          innerPadding: 8.0,
                          imageSize: 84.0,
                          imageUrl: random_data.randomImageUrl(
                            0,
                            0,
                          ),
                          imageRadius: 8.0,
                          cardStatus: 'Excellent',
                          cardStatusValue: 1.0,
                          subLabel1: '30s work',
                          subLabel1Icon: Icon(
                            Icons.back_hand_outlined,
                            color: FlutterFlowTheme.of(context).iconSecondary,
                            size: 14.0,
                          ),
                          subLabel2: '30s rest',
                          subLabel2Icon: Icon(
                            Icons.access_time,
                            color: FlutterFlowTheme.of(context).iconSecondary,
                            size: 14.0,
                          ),
                          label: 'Plyo Push-ups',
                          showOptionIcon: true,
                          showFavoriteIcon: true,
                        ),
                      ),
                    ].divide(SizedBox(height: 8.0)),
                  ),
                  Align(
                    alignment: AlignmentDirectional(-1.0, 0.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 12.0),
                      child: Text(
                        'Column and stats card',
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
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      wrapWithModel(
                        model: _model.columnCardModel,
                        updateCallback: () => safeSetState(() {}),
                        child: ColumnCardWidget(
                          itemName: 'Dino Kale or Lacianto',
                          status: 'Avoid',
                          percentageValue: 50.0,
                          duration: 10,
                          isFavourite: false,
                          subLabel: 'Test',
                          imageheight: 151.0,
                          showBadge: true,
                          imageurl:
                              'https://images.unsplash.com/photo-1614336215203-05a588f74627?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHw2fHxicm9jY29saXxlbnwwfHx8fDE3NTA3NDI5Njd8MA&ixlib=rb-4.1.0&q=80&w=1080',
                          showDurationRow: false,
                          onFavouriteTapAction: () async {},
                          onCardTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('Card tapped.'),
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
                        model: _model.statsCardModel,
                        updateCallback: () => safeSetState(() {}),
                        child: StatsCardWidget(
                          borderRadius: 12.0,
                          containerWidth: 166.0,
                          containerBackgroundColor: Colors.white,
                          icon: Icon(
                            Icons.sunny_snowing,
                            color: FlutterFlowTheme.of(context).primaryText,
                            size: 12.0,
                          ),
                          cardLabel: 'Breakfast',
                          percentageValue: 36.0,
                          cardSubLabel: 'CARBS',
                        ),
                      ),
                    ].divide(SizedBox(width: 10.0)),
                  ),
                  Align(
                    alignment: AlignmentDirectional(-1.0, 0.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 12.0),
                      child: Text(
                        'Large single card',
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
                        model: _model.largeFoodSingleCardModel,
                        updateCallback: () => safeSetState(() {}),
                        child: LargeFoodSingleCardWidget(
                          itemName: 'Grass-Fed Beef Tenderloin & Dijon Greens',
                          duration: 30,
                          percentageValue: 87.0,
                          status: 'Excellent',
                          videoUrl: '',
                          isFavourite: false,
                          image:
                              'https://images.unsplash.com/photo-1512620230221-c041ac15d906?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxMHx8Y2FjdHVzfGVufDB8fHx8MTc1MDc1MjIyMnww&ixlib=rb-4.1.0&q=80&w=1080',
                          onFavouriteTapAction: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    content: Text('tapped favourite'),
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
                          firstButtonIconAction: () async {},
                          secondButtonIconAction: () async {},
                          thirdButtonAction: () async {},
                          fourthButtonAction: () async {},
                          fifthButtonAction: () async {},
                          sixthButtonAction: () async {},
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
                        'Notification card',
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
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    child: wrapWithModel(
                      model: _model.notificationCardModel,
                      updateCallback: () => safeSetState(() {}),
                      child: NotificationCardWidget(
                        containerRadius: 24.0,
                        contentXpadding: 16.0,
                        contentYPadding: 16.0,
                        notifHeader: 'Digital Twin',
                        notifContent:
                            '\"Travelling! 🧳 Your Digital Twin has made a traveling list just for you  ',
                        time: '9:45 AM',
                      ),
                    ),
                  ),
                  Align(
                    alignment: AlignmentDirectional(-1.0, 0.0),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 12.0),
                      child: Text(
                        'Dashboard card',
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
                    model: _model.dashboardCardModel,
                    updateCallback: () => safeSetState(() {}),
                    child: DashboardCardWidget(
                      borderRadius: 18.0,
                      icon: Icon(
                        Icons.star_border,
                        color: FlutterFlowTheme.of(context).iconSecondary,
                        size: 16.0,
                      ),
                      label: 'Successes',
                      sublabel:
                          'Leftover bits from chopped vegetables and fruits are great to add to smoothies to prevent wasting food.',
                      labelcolor: FlutterFlowTheme.of(context).badgeGreen,
                      sublabelcolor: FlutterFlowTheme.of(context).textSecondary,
                      containerbgcolor: Colors.white,
                      containerbordercolor: Color(0xCCFFFFFF),
                      innerBgGradient1: Color(0xB2FFFFFF),
                      innerBgGradient2: Color(0x00FFFFFF),
                      borderthickness: 2.0,
                      innderpadding: 8.0,
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
                    child: wrapWithModel(
                      model: _model.collectionCardsModel,
                      updateCallback: () => safeSetState(() {}),
                      child: CollectionCardsWidget(
                        containerRadius: 16.0,
                        containerBGColor: Colors.white,
                        containerInnerPadding: 12.0,
                        numberOfItems: _model.sampleimageList.length,
                        subtext: 'Exercises',
                        subtextColor: FlutterFlowTheme.of(context).gray400,
                        subtextFontSize: 14.0,
                        collectionName: 'One of My Favorites',
                        collectionNameSize: 16.0,
                        collectionNameColor:
                            FlutterFlowTheme.of(context).textPrimary,
                        imageHeight: 168.0,
                        images: _model.sampleimageList,
                        onEditTapAction: () async {},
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
