import '/buttons/button_round/primary_button_round/primary_button_round_widget.dart';
import '/buttons/icon_button/icon_button_widget.dart';
import '/components/a_i_bubble_lottie_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'search_header_model.dart';
export 'search_header_model.dart';

class SearchHeaderWidget extends StatefulWidget {
  const SearchHeaderWidget({
    super.key,
    bool? isAiBubbleWoman,
    bool? showLeftButton,
    this.leftButtonIcon,
    this.leftBtnAction,
    this.containerBgColor1,
    this.containerBgColor2,
    this.containerBorderColor,
    bool? showRightButton1,
    this.rightButton1Icon,
    this.rightBtn1Action,
    bool? showColoredButton,
    this.coloredButtonIcon,
    this.coloredButtonAction,
    bool? isRightBtn1Disabled,
    this.showCirclesLogoButton,
    this.circlesLogoButtonAction,
    bool? showRightButton2,
    this.rightButton2Icon,
    this.rightButton2Action,
    bool? showListviewToggleBtn,
    bool? isListView,
    this.gridViewIcon,
    this.listViewIcon,
    this.gridListViewToggleAction,
    this.onTextfieldTap,
    this.circleType,
  })  : this.isAiBubbleWoman = isAiBubbleWoman ?? false,
        this.showLeftButton = showLeftButton ?? false,
        this.showRightButton1 = showRightButton1 ?? false,
        this.showColoredButton = showColoredButton ?? false,
        this.isRightBtn1Disabled = isRightBtn1Disabled ?? false,
        this.showRightButton2 = showRightButton2 ?? false,
        this.showListviewToggleBtn = showListviewToggleBtn ?? false,
        this.isListView = isListView ?? false;

  final bool isAiBubbleWoman;
  final bool showLeftButton;
  final Widget? leftButtonIcon;
  final Future Function()? leftBtnAction;
  final Color? containerBgColor1;
  final Color? containerBgColor2;
  final Color? containerBorderColor;
  final bool showRightButton1;
  final Widget? rightButton1Icon;
  final Future Function()? rightBtn1Action;
  final bool showColoredButton;
  final Widget? coloredButtonIcon;
  final Future Function()? coloredButtonAction;
  final bool isRightBtn1Disabled;
  final bool? showCirclesLogoButton;
  final Future Function()? circlesLogoButtonAction;
  final bool showRightButton2;
  final Widget? rightButton2Icon;
  final Future Function()? rightButton2Action;
  final bool showListviewToggleBtn;
  final bool isListView;
  final Widget? gridViewIcon;
  final Widget? listViewIcon;
  final Future Function()? gridListViewToggleAction;
  final Future Function()? onTextfieldTap;
  final String? circleType;

  @override
  State<SearchHeaderWidget> createState() => _SearchHeaderWidgetState();
}

class _SearchHeaderWidgetState extends State<SearchHeaderWidget> {
  late SearchHeaderModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SearchHeaderModel());

    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();
    _model.textFieldFocusNode!.addListener(() => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      children: [
        if (widget!.showLeftButton)
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 16.0, 0.0),
            child: wrapWithModel(
              model: _model.leftButtonModel,
              updateCallback: () => safeSetState(() {}),
              child: IconButtonWidget(
                buttonDiameter: 44.0,
                borderColor: FlutterFlowTheme.of(context).strokeButtonSecondary,
                innerPadding: 5.0,
                buttonColor:
                    FlutterFlowTheme.of(context).buttonSecondaryDefault,
                isGradient: false,
                buttonIcon: widget!.leftButtonIcon,
                isDisabled: false,
                onTapAction: () async {
                  await widget.leftBtnAction?.call();
                },
              ),
            ),
          ),
        Expanded(
          child: InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () async {
              await widget.onTextfieldTap?.call();
            },
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    valueOrDefault<Color>(
                      widget!.containerBgColor1,
                      Colors.transparent,
                    ),
                    valueOrDefault<Color>(
                      widget!.containerBgColor2,
                      Color(0x7F000000),
                    )
                  ],
                  stops: [0.0, 1.0],
                  begin: AlignmentDirectional(-1.0, 0.0),
                  end: AlignmentDirectional(1.0, 0),
                ),
                borderRadius: BorderRadius.circular(12.0),
                border: Border.all(
                  color: valueOrDefault<Color>(
                    widget!.containerBorderColor,
                    Color(0x1AFFFFFF),
                  ),
                  width: 1.0,
                ),
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(8.0, 5.0, 8.0, 5.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 42.0,
                      height: 42.0,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border.all(
                          color: Colors.transparent,
                        ),
                      ),
                      child: wrapWithModel(
                        model: _model.aIBubbleLottieModel,
                        updateCallback: () => safeSetState(() {}),
                        child: AIBubbleLottieWidget(
                          lottieHeight: 42.0,
                          lottieWidth: 42.0,
                          isAutoAnimate: true,
                          isAiBubbleWoman: widget!.isAiBubbleWoman,
                        ),
                      ),
                    ),
                    Expanded(
                      child: TextFormField(
                        controller: _model.textController,
                        focusNode: _model.textFieldFocusNode,
                        onChanged: (_) => EasyDebounce.debounce(
                          '_model.textController',
                          Duration(milliseconds: 0),
                          () => safeSetState(() {}),
                        ),
                        autofocus: false,
                        readOnly: true,
                        obscureText: false,
                        decoration: InputDecoration(
                          isDense: true,
                          labelStyle:
                              FlutterFlowTheme.of(context).labelMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    letterSpacing: 0.0,
                                  ),
                          hintText: 'Ask anything...',
                          hintStyle: FlutterFlowTheme.of(context)
                              .labelMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color: FlutterFlowTheme.of(context).primaryText,
                                letterSpacing: 0.0,
                              ),
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          focusedErrorBorder: InputBorder.none,
                          hoverColor: Colors.transparent,
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.normal,
                            ),
                        cursorColor: FlutterFlowTheme.of(context).primaryText,
                        enableInteractiveSelection: true,
                        validator:
                            _model.textControllerValidator.asValidator(context),
                      ),
                    ),
                  ].divide(SizedBox(width: 10.0)),
                ),
              ),
            ),
          ),
        ),
        if (widget!.showRightButton1)
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 0.0, 0.0),
            child: wrapWithModel(
              model: _model.rightButtonModel,
              updateCallback: () => safeSetState(() {}),
              child: IconButtonWidget(
                buttonDiameter: 44.0,
                borderColor: FlutterFlowTheme.of(context).strokeButtonSecondary,
                innerPadding: 5.0,
                buttonColor:
                    FlutterFlowTheme.of(context).buttonSecondaryDefault,
                isGradient: false,
                buttonIcon: widget!.rightButton1Icon,
                isDisabled: widget!.isRightBtn1Disabled,
                onTapAction: () async {
                  await widget.rightBtn1Action?.call();
                },
              ),
            ),
          ),
        if (widget!.showRightButton2)
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 0.0, 0.0),
            child: wrapWithModel(
              model: _model.rightButton2Model,
              updateCallback: () => safeSetState(() {}),
              child: IconButtonWidget(
                buttonDiameter: 44.0,
                borderColor: FlutterFlowTheme.of(context).strokeButtonSecondary,
                innerPadding: 5.0,
                buttonColor:
                    FlutterFlowTheme.of(context).buttonSecondaryDefault,
                isGradient: false,
                buttonIcon: widget!.rightButton2Icon,
                isDisabled: widget!.isRightBtn1Disabled,
                onTapAction: () async {
                  await widget.rightButton2Action?.call();
                },
              ),
            ),
          ),
        if (widget!.showListviewToggleBtn == true)
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 0.0, 0.0),
            child: Builder(
              builder: (context) {
                if (widget!.isListView == false) {
                  return wrapWithModel(
                    model: _model.gridViewButtonModel,
                    updateCallback: () => safeSetState(() {}),
                    child: IconButtonWidget(
                      buttonDiameter: 44.0,
                      borderColor:
                          FlutterFlowTheme.of(context).strokeButtonSecondary,
                      innerPadding: 5.0,
                      buttonColor: FlutterFlowTheme.of(context).buttonSecondary,
                      isGradient: false,
                      buttonIcon: widget!.gridViewIcon,
                      isDisabled: false,
                      onTapAction: () async {
                        await widget.gridListViewToggleAction?.call();
                      },
                    ),
                  );
                } else {
                  return wrapWithModel(
                    model: _model.listViewButtonModel,
                    updateCallback: () => safeSetState(() {}),
                    child: IconButtonWidget(
                      buttonDiameter: 44.0,
                      borderColor:
                          FlutterFlowTheme.of(context).strokeButtonSecondary,
                      innerPadding: 5.0,
                      buttonColor: FlutterFlowTheme.of(context).buttonSecondary,
                      isGradient: false,
                      buttonIcon: widget!.listViewIcon,
                      isDisabled: false,
                      onTapAction: () async {
                        await widget.gridListViewToggleAction?.call();
                      },
                    ),
                  );
                }
              },
            ),
          ),
        if (widget!.showColoredButton)
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 0.0, 0.0),
            child: wrapWithModel(
              model: _model.primaryButtonRoundModel,
              updateCallback: () => safeSetState(() {}),
              child: PrimaryButtonRoundWidget(
                buttonDiameter: 44.0,
                isDisabled: false,
                buttonBorderColor: FlutterFlowTheme.of(context).buttonPrimary1,
                icon: widget!.coloredButtonIcon,
                onTap: () async {
                  await widget.coloredButtonAction?.call();
                },
              ),
            ),
          ),
        if (widget!.showCirclesLogoButton == true)
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 0.0, 0.0),
            child: InkWell(
              splashColor: Colors.transparent,
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () async {
                await widget.circlesLogoButtonAction?.call();
              },
              child: Container(
                width: 44.0,
                height: 44.0,
                decoration: BoxDecoration(),
                child: Stack(
                  children: [
                    Builder(
                      builder: (context) {
                        if (widget!.circleType == 'Longevity') {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: Image.asset(
                              'packages/whitelableapp_components_library_zjscap/assets/images/Selected=Left_Top,_Color=Brown.png',
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          );
                        } else if (widget!.circleType == 'Health') {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: Image.asset(
                              'packages/whitelableapp_components_library_zjscap/assets/images/Selected=Right_Top,_Color=Brown.png',
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          );
                        } else if (widget!.circleType == 'Performance') {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: Image.asset(
                              'packages/whitelableapp_components_library_zjscap/assets/images/Selected=Left_Bottom,_Color=Brown.png',
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          );
                        } else if (widget!.circleType == 'Environment') {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: Image.asset(
                              'packages/whitelableapp_components_library_zjscap/assets/images/Selected=Bottom_Right,_Color=Brown.png',
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          );
                        } else if (widget!.circleType == 'Life Energy') {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: Image.asset(
                              'packages/whitelableapp_components_library_zjscap/assets/images/Selected=Default,_Color=Gold.png',
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          );
                        } else {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: Image.asset(
                              'packages/whitelableapp_components_library_zjscap/assets/images/Selected=Default,_Color=Brown.png',
                              width: 200.0,
                              height: 200.0,
                              fit: BoxFit.cover,
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
