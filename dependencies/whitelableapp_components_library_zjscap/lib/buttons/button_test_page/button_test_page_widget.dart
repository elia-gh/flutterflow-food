import '/buttons/button/primary_button/primary_button_widget.dart';
import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/buttons/button/tertiary_button/tertiary_button_widget.dart';
import '/buttons/button_round/primary_button_round/primary_button_round_widget.dart';
import '/buttons/button_round/secondary_button_round/secondary_button_round_widget.dart';
import '/buttons/button_round/tertiary_button_round/tertiary_button_round_widget.dart';
import '/buttons/button_with_two_icons/primary_button_two_icons/primary_button_two_icons_widget.dart';
import '/buttons/button_with_two_icons/secondary_button_two_icons/secondary_button_two_icons_widget.dart';
import '/buttons/button_with_two_icons/tertiary_button_two_icons/tertiary_button_two_icons_widget.dart';
import '/buttons/checkbox/custom_check_box/custom_check_box_widget.dart';
import '/buttons/link_button/primary_link_button/primary_link_button_widget.dart';
import '/buttons/link_button/secondary_link_button/secondary_link_button_widget.dart';
import '/buttons/link_button/tertiary_link_button/tertiary_link_button_widget.dart';
import '/buttons/link_button_with_icon/primary_link_button_dynamic/primary_link_button_dynamic_widget.dart';
import '/buttons/link_button_with_icon/secondary_link_button_dynamic/secondary_link_button_dynamic_widget.dart';
import '/buttons/link_button_with_icon/tertiary_link_button_with_icon/tertiary_link_button_with_icon_widget.dart';
import '/buttons/radio_button/vertical_custom_radio/vertical_custom_radio_widget.dart';
import '/buttons/switch/custom_switch/custom_switch_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'button_test_page_model.dart';
export 'button_test_page_model.dart';

class ButtonTestPageWidget extends StatefulWidget {
  const ButtonTestPageWidget({super.key});

  static String routeName = 'ButtonTestPage';
  static String routePath = '/buttonTestPage';
  static void maybeSetRouteName(String? updatedRouteName) =>
      routeName = updatedRouteName ?? routeName;
  static void maybeSetRoutePath(String? updatedRoutePath) =>
      routePath = updatedRoutePath ?? routePath;

  @override
  State<ButtonTestPageWidget> createState() => _ButtonTestPageWidgetState();
}

class _ButtonTestPageWidgetState extends State<ButtonTestPageWidget> {
  late ButtonTestPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ButtonTestPageModel());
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
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 30.0, 0.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      wrapWithModel(
                        model: _model.primaryButtonModel,
                        updateCallback: () => safeSetState(() {}),
                        child: PrimaryButtonWidget(
                          buttonWidth: 150.0,
                          buttonHeight: 40.0,
                          buttonName: 'Start Workout',
                          isDisabled: false,
                          buttonFontSize: 16.0,
                          onTap: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    title: Text('Alert'),
                                    content: Text('Success!'),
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
                        model: _model.secondaryButtonModel,
                        updateCallback: () => safeSetState(() {}),
                        child: SecondaryButtonWidget(
                          buttonName: 'Start Workout',
                          isDisabled: false,
                          buttonFontSize: 16.0,
                          onTap: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    title: Text('Alert'),
                                    content: Text('Success!'),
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
                    ].divide(SizedBox(width: 10.0)),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 30.0, 0.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      wrapWithModel(
                        model: _model.tertiaryButtonModel,
                        updateCallback: () => safeSetState(() {}),
                        child: TertiaryButtonWidget(
                          buttonWidth: 150.0,
                          buttonHeight: 40.0,
                          buttonName: 'Start Workout',
                          isDisabled: false,
                          buttonFontSize: 16,
                          onTap: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    title: Text('Alert'),
                                    content: Text('Success!'),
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
                        model: _model.primaryButtonTwoIconsModel,
                        updateCallback: () => safeSetState(() {}),
                        child: PrimaryButtonTwoIconsWidget(
                          buttonWidth: 100.0,
                          buttonHeight: 40.0,
                          buttonName: 'Start Workout',
                          isDisabled: false,
                          buttonFontSize: 18,
                          onTap: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    title: Text('Alert'),
                                    content: Text('Success!'),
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
                    ].divide(SizedBox(width: 10.0)),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 30.0, 0.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      wrapWithModel(
                        model: _model.secondaryButtonTwoIconsModel,
                        updateCallback: () => safeSetState(() {}),
                        child: SecondaryButtonTwoIconsWidget(
                          buttonWidth: 120.0,
                          buttonHeight: 40.0,
                          buttonName: 'Start Workout',
                          isDisabled: false,
                          buttonFontSize: 18,
                          onTap: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    title: Text('Alert'),
                                    content: Text('Success!'),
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
                    ].divide(SizedBox(width: 10.0)),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 30.0, 0.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      wrapWithModel(
                        model: _model.tertiaryButtonTwoIconsModel,
                        updateCallback: () => safeSetState(() {}),
                        child: TertiaryButtonTwoIconsWidget(
                          buttonWidth: 120.0,
                          buttonHeight: 40.0,
                          buttonName: 'Start Workout',
                          isDisabled: false,
                          buttonFontSize: 18,
                          onTap: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    title: Text('Alert'),
                                    content: Text('Success!'),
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
                    ].divide(SizedBox(width: 10.0)),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 30.0, 0.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      wrapWithModel(
                        model: _model.primaryButtonRoundModel,
                        updateCallback: () => safeSetState(() {}),
                        child: PrimaryButtonRoundWidget(
                          buttonDiameter: 50.0,
                          isDisabled: false,
                          icon: FaIcon(
                            FontAwesomeIcons.play,
                            color:
                                FlutterFlowTheme.of(context).primaryBackground,
                            size: 12.0,
                          ),
                          onTap: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    title: Text('Alert'),
                                    content: Text('Success!'),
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
                        model: _model.secondaryButtonRoundModel,
                        updateCallback: () => safeSetState(() {}),
                        child: SecondaryButtonRoundWidget(
                          buttonWidth: 50.0,
                          buttonHeight: 50.0,
                          isDisabled: false,
                          buttonBorderColor: FlutterFlowTheme.of(context)
                              .buttonColorBorderDisabled,
                          icon: Icon(
                            Icons.arrow_back_ios_new,
                            color: FlutterFlowTheme.of(context).secondaryText,
                            size: 16.0,
                          ),
                          onTap: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    title: Text('Alert'),
                                    content: Text('Success'),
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
                        model: _model.tertiaryButtonRoundModel,
                        updateCallback: () => safeSetState(() {}),
                        child: TertiaryButtonRoundWidget(
                          buttonWidth: 45.0,
                          buttonHeight: 45.0,
                          isDisabled: false,
                          icon: Icon(
                            Icons.arrow_forward_ios_rounded,
                            color:
                                FlutterFlowTheme.of(context).primaryBackground,
                            size: 16.0,
                          ),
                          onTap: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    title: Text('Alert'),
                                    content: Text('Success!'),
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
                    ].divide(SizedBox(width: 10.0)),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 30.0, 0.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      wrapWithModel(
                        model: _model.secondaryLinkButtonModel,
                        updateCallback: () => safeSetState(() {}),
                        child: SecondaryLinkButtonWidget(
                          buttonName: 'Navigate Back',
                          isDisabled: false,
                          buttonFontSize: 18,
                          onTap: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    title: Text('Alert'),
                                    content: Text('Success!'),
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
                        model: _model.tertiaryLinkButtonModel,
                        updateCallback: () => safeSetState(() {}),
                        child: TertiaryLinkButtonWidget(
                          buttonName: 'Navigate back',
                          isDisabled: false,
                          buttonFontSize: 18,
                          onTap: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    title: Text('Alert'),
                                    content: Text('Success!'),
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
                    ].divide(SizedBox(width: 10.0)),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 30.0, 0.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      wrapWithModel(
                        model: _model.primaryLinkButtonModel,
                        updateCallback: () => safeSetState(() {}),
                        child: PrimaryLinkButtonWidget(
                          buttonName: 'Navigate Back',
                          isDisabled: false,
                          buttonFontSize: 22,
                          onTap: () async {
                            context.safePop();
                          },
                        ),
                      ),
                      wrapWithModel(
                        model: _model.primaryLinkButtonDynamicModel,
                        updateCallback: () => safeSetState(() {}),
                        child: PrimaryLinkButtonDynamicWidget(
                          buttonName: 'Navigate Back',
                          isDisabled: false,
                          buttonFontSize: 22,
                          onTap: () async {
                            context.pushNamed(ButtonTestPageWidget.routeName);
                          },
                        ),
                      ),
                    ].divide(SizedBox(width: 30.0)),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 30.0, 0.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      wrapWithModel(
                        model: _model.secondaryLinkButtonDynamicModel,
                        updateCallback: () => safeSetState(() {}),
                        child: SecondaryLinkButtonDynamicWidget(
                          buttonName: 'Navigate Back',
                          isDisabled: false,
                          buttonFontSize: 18,
                          onTap: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    title: Text('Alert'),
                                    content: Text('Success!'),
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
                        model: _model.tertiaryLinkButtonWithIconModel,
                        updateCallback: () => safeSetState(() {}),
                        child: TertiaryLinkButtonWithIconWidget(
                          buttonName: 'Navigate Back',
                          isDisabled: false,
                          buttonFontSize: 18,
                          onTap: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    title: Text('Alert'),
                                    content: Text('Success!'),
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
                    ].divide(SizedBox(width: 10.0)),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 30.0, 0.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      wrapWithModel(
                        model: _model.customSwitchModel,
                        updateCallback: () => safeSetState(() {}),
                        child: CustomSwitchWidget(
                          isDisabled: false,
                          onToggledOn: () async {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Toggled On!',
                                  style: TextStyle(
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                  ),
                                  textAlign: TextAlign.justify,
                                ),
                                duration: Duration(milliseconds: 4000),
                                backgroundColor:
                                    FlutterFlowTheme.of(context).secondary,
                              ),
                            );
                          },
                          onToggledOff: () async {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Toggled Off',
                                  style: TextStyle(
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                  ),
                                ),
                                duration: Duration(milliseconds: 4000),
                                backgroundColor:
                                    FlutterFlowTheme.of(context).secondary,
                              ),
                            );
                          },
                        ),
                      ),
                      wrapWithModel(
                        model: _model.customCheckBoxModel,
                        updateCallback: () => safeSetState(() {}),
                        child: CustomCheckBoxWidget(
                          isDisabled: false,
                          onToggledOn: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    title: Text('Success'),
                                    content: Text(
                                        'Toggled ${_model.customCheckBoxModel.checkboxValue?.toString()}'),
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
                          onToggledOff: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    title: Text('Alert'),
                                    content: Text(
                                        'Toggled ${_model.customCheckBoxModel.checkboxValue?.toString()}'),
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
                        model: _model.verticalCustomRadioModel,
                        updateCallback: () => safeSetState(() {}),
                        child: VerticalCustomRadioWidget(
                          isDisabled: false,
                          optionHeight: 30.0,
                          dataOptions: FFAppState().sampleDropdownData,
                          onSelected: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return WebViewAware(
                                  child: AlertDialog(
                                    title: Text('Success!'),
                                    content: Text(_model
                                        .verticalCustomRadioModel
                                        .radioButtonValue!),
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
                    ].divide(SizedBox(width: 30.0)),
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
