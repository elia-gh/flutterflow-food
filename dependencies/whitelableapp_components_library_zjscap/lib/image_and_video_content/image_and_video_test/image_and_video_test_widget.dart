import '/cards/food_overview_single_card_dynamic_icon/food_overview_single_card_dynamic_icon_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/image_and_video_content/image_square/image_square_widget.dart';
import '/image_and_video_content/profile_icon/profile_icon_widget.dart';
import '/inputs/dropdown_with_border/dropdown_with_border_widget.dart';
import '/inputs/text_field_with_label/text_field_with_label_widget.dart';
import '/list_items/cycle_tab/cycle_tab_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'image_and_video_test_model.dart';
export 'image_and_video_test_model.dart';

class ImageAndVideoTestWidget extends StatefulWidget {
  const ImageAndVideoTestWidget({super.key});

  static String routeName = 'ImageAndVideoTest';
  static String routePath = '/imageAndVideoTest';
  static void maybeSetRouteName(String? updatedRouteName) =>
      routeName = updatedRouteName ?? routeName;
  static void maybeSetRoutePath(String? updatedRoutePath) =>
      routePath = updatedRoutePath ?? routePath;

  @override
  State<ImageAndVideoTestWidget> createState() =>
      _ImageAndVideoTestWidgetState();
}

class _ImageAndVideoTestWidgetState extends State<ImageAndVideoTestWidget> {
  late ImageAndVideoTestModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ImageAndVideoTestModel());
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
        backgroundColor: FlutterFlowTheme.of(context).grey200,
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
            padding: EdgeInsets.all(12.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  wrapWithModel(
                    model: _model.imageSquareModel1,
                    updateCallback: () => safeSetState(() {}),
                    child: ImageSquareWidget(
                      image: 'https://picsum.photos/id/237/250',
                      width: 151.5,
                      height: 151.5,
                      borderColor:
                          FlutterFlowTheme.of(context).secondaryBackground,
                    ),
                  ),
                  wrapWithModel(
                    model: _model.imageSquareModel2,
                    updateCallback: () => safeSetState(() {}),
                    child: ImageSquareWidget(
                      image: 'https://picsum.photos/id/237/250',
                      width: 84.0,
                      height: 84.0,
                      borderColor:
                          FlutterFlowTheme.of(context).secondaryBackground,
                    ),
                  ),
                  wrapWithModel(
                    model: _model.imageSquareModel3,
                    updateCallback: () => safeSetState(() {}),
                    child: ImageSquareWidget(
                      image: 'https://picsum.photos/id/237/250',
                      width: 64.0,
                      height: 64.0,
                      borderColor:
                          FlutterFlowTheme.of(context).secondaryBackground,
                    ),
                  ),
                  wrapWithModel(
                    model: _model.profileIconModel1,
                    updateCallback: () => safeSetState(() {}),
                    child: ProfileIconWidget(
                      image: 'https://picsum.photos/id/237/250',
                      bgColor: FlutterFlowTheme.of(context).secondaryBackground,
                      imageWidth: 90.0,
                      imageHeight: 90.0,
                      buttonIconHeight: 32.0,
                      buttonIconWidth: 32.0,
                      icon: Icon(
                        Icons.photo_camera_outlined,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 20.0,
                      ),
                      buttonIconBg: FlutterFlowTheme.of(context).grey200,
                      buttonIconBorder:
                          FlutterFlowTheme.of(context).secondaryBackground,
                      hasButton: true,
                      hasGradientBorder: false,
                      onTapIcon: () async {},
                    ),
                  ),
                  wrapWithModel(
                    model: _model.profileIconModel2,
                    updateCallback: () => safeSetState(() {}),
                    child: ProfileIconWidget(
                      image:
                          'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/whitelableapp-components-library-zjscap/assets/c75b05xjtu72/avatar2.jpg',
                      bgColor: FlutterFlowTheme.of(context).secondaryBackground,
                      imageWidth: 56.0,
                      imageHeight: 56.0,
                      icon: Icon(
                        Icons.photo_camera_outlined,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 14.0,
                      ),
                      buttonIconBg: FlutterFlowTheme.of(context).grey200,
                      buttonIconBorder:
                          FlutterFlowTheme.of(context).secondaryBackground,
                      hasButton: false,
                      gradientBorderWidth: 64.0,
                      gradientBorderHeight: 64.0,
                      hasGradientBorder: true,
                      gradientStartColor:
                          FlutterFlowTheme.of(context).buttonPrimary1,
                      gradientEndColor:
                          FlutterFlowTheme.of(context).buttonPrimary2,
                      gradientThickness: 4.0,
                      onTapIcon: () async {},
                    ),
                  ),
                  wrapWithModel(
                    model: _model.profileIconModel3,
                    updateCallback: () => safeSetState(() {}),
                    child: ProfileIconWidget(
                      image: 'https://picsum.photos/id/237/250',
                      bgColor: FlutterFlowTheme.of(context).secondaryBackground,
                      imageWidth: 56.0,
                      imageHeight: 56.0,
                      icon: Icon(
                        Icons.photo_camera_outlined,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 14.0,
                      ),
                      buttonIconBg: FlutterFlowTheme.of(context).grey200,
                      buttonIconBorder:
                          FlutterFlowTheme.of(context).secondaryBackground,
                      hasButton: false,
                      gradientBorderWidth: 64.0,
                      gradientBorderHeight: 64.0,
                      hasGradientBorder: true,
                      gradientStartColor: Color(0x4CFFFFFF),
                      gradientEndColor: Color(0x4CFFFFFF),
                      gradientThickness: 2.0,
                      onTapIcon: () async {},
                    ),
                  ),
                  wrapWithModel(
                    model: _model.foodOverviewSingleCardDynamicIconModel,
                    updateCallback: () => safeSetState(() {}),
                    child: FoodOverviewSingleCardDynamicIconWidget(
                      title: 'Title',
                      image: 'https://picsum.photos/id/237/250',
                      date: 'June 01, 2025',
                      icon: Icon(
                        FFIcons.kshare,
                        size: 18.0,
                      ),
                      description:
                          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. In commodo dapibus. Lorem ipsum dolor sit amet, conse adipiscing elit. In commodo dapibus.',
                      profileImage: 'https://picsum.photos/id/237/250',
                      iconAction: () async {},
                    ),
                  ),
                  wrapWithModel(
                    model: _model.textFieldWithLabelModel,
                    updateCallback: () => safeSetState(() {}),
                    child: TextFieldWithLabelWidget(
                      hintText: '',
                      textSize: 16.0,
                      textColor: FlutterFlowTheme.of(context).textPrimary,
                      bgColor: FlutterFlowTheme.of(context).secondaryBackground,
                      labelText: 'Name',
                      labelTextColor:
                          FlutterFlowTheme.of(context).textSecondary,
                      borderColor: FlutterFlowTheme.of(context).strokeSecondary,
                      initialValue: 'Hello',
                      height: 60.0,
                      isBGGradient: true,
                      bgGradient1:
                          FlutterFlowTheme.of(context).secondaryBackground,
                      bgGradient2:
                          FlutterFlowTheme.of(context).secondaryBackground,
                      isEdit: true,
                      onChange: () async {},
                    ),
                  ),
                  wrapWithModel(
                    model: _model.dropdownWithBorderModel,
                    updateCallback: () => safeSetState(() {}),
                    child: DropdownWithBorderWidget(
                      label: 'Voice',
                      hintText: 'Select...',
                      width: MediaQuery.sizeOf(context).width,
                      options: FFAppState().sampleChipsValues,
                      onSelected: () async {},
                    ),
                  ),
                  Builder(
                    builder: (context) {
                      final cycle = FFAppState().sampleCycle.toList();

                      return ListView.separated(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        itemCount: cycle.length,
                        separatorBuilder: (_, __) => SizedBox(height: 12.0),
                        itemBuilder: (context, cycleIndex) {
                          final cycleItem = cycle[cycleIndex];
                          return Padding(
                            padding: EdgeInsets.all(12.0),
                            child: CycleTabWidget(
                              key: Key(
                                  'Key7a8_${cycleIndex}_of_${cycle.length}'),
                              text: getJsonField(
                                cycleItem,
                                r'''$.cycle_days''',
                              ).toString(),
                              textSize: 16.0,
                              textColor:
                                  FlutterFlowTheme.of(context).textPrimary,
                              subtext: getJsonField(
                                cycleItem,
                                r'''$.range''',
                              ).toString(),
                              subtextSize: 12.0,
                              subtextColor:
                                  FlutterFlowTheme.of(context).textSecondary,
                              icon: Icon(
                                Icons.arrow_forward_ios_outlined,
                                color:
                                    FlutterFlowTheme.of(context).iconSecondary,
                                size: 16.0,
                              ),
                              cycleCircleSize: 7.2,
                              dailyCycle: getJsonField(
                                cycleItem,
                                r'''$.daily_status''',
                              ),
                              onTap: () async {},
                            ),
                          );
                        },
                      );
                    },
                  ),
                ].divide(SizedBox(height: 8.0)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
