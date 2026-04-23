import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/inputs/custom_chips_selection_area/custom_chips_selection_area_widget.dart';
import '/inputs/custom_dropdown_selection/custom_dropdown_selection_widget.dart';
import '/inputs/custom_text_area/custom_text_area_widget.dart';
import '/inputs/custom_text_field/custom_text_field_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'input_fields_test_page_model.dart';
export 'input_fields_test_page_model.dart';

class InputFieldsTestPageWidget extends StatefulWidget {
  const InputFieldsTestPageWidget({super.key});

  static String routeName = 'InputFieldsTestPage';
  static String routePath = '/inputFieldsTestPage';
  static void maybeSetRouteName(String? updatedRouteName) =>
      routeName = updatedRouteName ?? routeName;
  static void maybeSetRoutePath(String? updatedRoutePath) =>
      routePath = updatedRoutePath ?? routePath;

  @override
  State<InputFieldsTestPageWidget> createState() =>
      _InputFieldsTestPageWidgetState();
}

class _InputFieldsTestPageWidgetState extends State<InputFieldsTestPageWidget> {
  late InputFieldsTestPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => InputFieldsTestPageModel());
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
          child: Container(
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).strokeSecondary,
            ),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(
                  valueOrDefault<double>(
                    MediaQuery.sizeOf(context).width * 0.05,
                    0.0,
                  ),
                  0.0,
                  valueOrDefault<double>(
                    MediaQuery.sizeOf(context).width * 0.05,
                    0.0,
                  ),
                  0.0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Container(
                              width: MediaQuery.sizeOf(context).width * 0.9,
                              decoration: BoxDecoration(),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 20.0, 0.0, 0.0),
                                child: wrapWithModel(
                                  model: _model.customTextFieldModel1,
                                  updateCallback: () => safeSetState(() {}),
                                  child: CustomTextFieldWidget(
                                    textField: 'Editing the name...',
                                    icon: Icon(
                                      FFIcons.kpencilsimple,
                                      size: 15.0,
                                    ),
                                    onChange: () async {},
                                    onSubmit: () async {},
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              width: MediaQuery.sizeOf(context).width * 0.9,
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 10.0, 0.0, 0.0),
                                child: wrapWithModel(
                                  model: _model.customTextFieldModel2,
                                  updateCallback: () => safeSetState(() {}),
                                  child: CustomTextFieldWidget(
                                    textField: 'Editing the link...',
                                    icon: Icon(
                                      Icons.link,
                                      size: 15.0,
                                    ),
                                    onChange: () async {},
                                    onSubmit: () async {},
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              width: MediaQuery.sizeOf(context).width * 0.9,
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 10.0, 0.0, 0.0),
                                child: wrapWithModel(
                                  model: _model.customTextFieldModel3,
                                  updateCallback: () => safeSetState(() {}),
                                  child: CustomTextFieldWidget(
                                    textField: 'Editing the food...',
                                    icon: Icon(
                                      Icons.food_bank,
                                      size: 15.0,
                                    ),
                                    onChange: () async {},
                                    onSubmit: () async {},
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Container(
                                width: MediaQuery.sizeOf(context).width * 0.9,
                                child: wrapWithModel(
                                  model: _model.customTextAreaModel,
                                  updateCallback: () => safeSetState(() {}),
                                  child: CustomTextAreaWidget(
                                    labelText: 'Feedback',
                                    valueText: 'Enter text here...',
                                    minLines: 1,
                                    maxLines: 5,
                                    height: 150.0,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Container(
                                width: MediaQuery.sizeOf(context).width * 0.9,
                                child: wrapWithModel(
                                  model: _model.customChipsSelectionAreaModel,
                                  updateCallback: () => safeSetState(() {}),
                                  child: CustomChipsSelectionAreaWidget(
                                    labelText: 'Feedback',
                                    valueText: '',
                                    height: 300.0,
                                    chipOptions: FFAppState().sampleChipsValues,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.44,
                                    decoration: BoxDecoration(),
                                    child: wrapWithModel(
                                      model:
                                          _model.customDropdownSelectionModel1,
                                      updateCallback: () => safeSetState(() {}),
                                      child: CustomDropdownSelectionWidget(
                                        label: 'Label',
                                        hintText: 'Select option...',
                                        options:
                                            FFAppState().sampleDropdownData,
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.44,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.44,
                                    decoration: BoxDecoration(),
                                    child: wrapWithModel(
                                      model:
                                          _model.customDropdownSelectionModel2,
                                      updateCallback: () => safeSetState(() {}),
                                      child: CustomDropdownSelectionWidget(
                                        label: 'Label',
                                        hintText: 'Select option...',
                                        options:
                                            FFAppState().sampleDropdownData,
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.44,
                                      ),
                                    ),
                                  ),
                                ].divide(SizedBox(
                                    width: MediaQuery.sizeOf(context).width *
                                        0.02)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.9,
                                    decoration: BoxDecoration(),
                                    child: wrapWithModel(
                                      model:
                                          _model.customDropdownSelectionModel3,
                                      updateCallback: () => safeSetState(() {}),
                                      child: CustomDropdownSelectionWidget(
                                        label: 'Country',
                                        hintText: 'Select option...',
                                        options:
                                            FFAppState().sampleDropdownData,
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.9,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.9,
                                    decoration: BoxDecoration(),
                                    child: wrapWithModel(
                                      model:
                                          _model.customDropdownSelectionModel4,
                                      updateCallback: () => safeSetState(() {}),
                                      child: CustomDropdownSelectionWidget(
                                        label: 'State',
                                        hintText: 'Select option...',
                                        options:
                                            FFAppState().sampleDropdownData,
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.9,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 10.0),
                                child: Text(
                                  'Dropdown with Reps Selection and Button',
                                  textAlign: TextAlign.start,
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        package:
                                            'whitelableapp_components_library_zjscap',
                                        fontSize: 16.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.9,
                                    height: 230.0,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 30.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 10.0),
                                child: Text(
                                  'Reps and Weight Selection',
                                  textAlign: TextAlign.start,
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        package:
                                            'whitelableapp_components_library_zjscap',
                                        fontSize: 16.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
