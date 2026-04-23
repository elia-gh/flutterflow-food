import '/flutter_flow/flutter_flow_util.dart';
import 'package:whitelableapp_components_library_zjscap/buttons/button_round/secondary_button_round/secondary_button_round_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/buttons/icon_button/icon_button_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'diary_subcontent_header_model.dart';
export 'diary_subcontent_header_model.dart';

class DiarySubcontentHeaderWidget extends StatefulWidget {
  const DiarySubcontentHeaderWidget({
    super.key,
    this.leftIcon,
    this.title,
    this.subtitle,
    this.rightText,
    this.buttonAction,
    this.editIconAction,
    this.rightIcon,
  });

  final Widget? leftIcon;
  final String? title;
  final String? subtitle;
  final String? rightText;
  final Future Function()? buttonAction;
  final Future Function()? editIconAction;
  final Widget? rightIcon;

  @override
  State<DiarySubcontentHeaderWidget> createState() =>
      _DiarySubcontentHeaderWidgetState();
}

class _DiarySubcontentHeaderWidgetState
    extends State<DiarySubcontentHeaderWidget> {
  late DiarySubcontentHeaderModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DiarySubcontentHeaderModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).bGCardPrimary1,
            FlutterFlowTheme.of(context).bGCardPrimary2
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokePrimary,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 10.0, 16.0, 10.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    whitelableapp_components_library_zjscap_util.wrapWithModel(
                      model: _model.iconButtonModel,
                      updateCallback: () => safeSetState(() {}),
                      child: whitelableapp_components_library_zjscap
                          .IconButtonWidget(
                        buttonDiameter: 28.0,
                        borderColor:
                            FlutterFlowTheme.of(context).strokeButtonSecondary,
                        innerPadding: 1.0,
                        isGradient: true,
                        buttonIcon: widget.leftIcon,
                        gradientColor1:
                            FlutterFlowTheme.of(context).bGPopupGradientTop,
                        gradientColor2:
                            FlutterFlowTheme.of(context).bGPopupGradientBottom,
                        isDisabled: false,
                        gradientAngleDegrees: 270.0,
                        buttonGradientColorLeft:
                            FlutterFlowTheme.of(context).bGPopupGradientTop,
                        buttonGradientColorRight:
                            FlutterFlowTheme.of(context).bGPopupGradientBottom,
                        onTapAction: () async {},
                      ),
                    ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 0.0, 0.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            valueOrDefault<String>(
                              widget.title,
                              'Breakfast',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  fontSize: 16.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.normal,
                                ),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Text(
                                valueOrDefault<String>(
                                  widget.subtitle,
                                  '10:30 AM',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      color: FlutterFlowTheme.of(context)
                                          .textSecondary,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                              InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  await widget.editIconAction?.call();
                                },
                                child: Icon(
                                  Icons.mode_outlined,
                                  color:
                                      FlutterFlowTheme.of(context).iconTertiary,
                                  size: 14.0,
                                ),
                              ),
                            ].divide(SizedBox(width: 4.0)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    if (widget.rightText != null && widget.rightText != '')
                      Text(
                        valueOrDefault<String>(
                          widget.rightText,
                          '420kcal',
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              color: FlutterFlowTheme.of(context).textSecondary,
                              fontSize: 12.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.normal,
                            ),
                      ),
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 0.0, 0.0),
                      child: Icon(
                        Icons.keyboard_arrow_up_rounded,
                        color: FlutterFlowTheme.of(context).secondaryText,
                        size: 16.0,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(15.0, 15.0, 15.0, 15.0),
            child: Container(
              width: double.infinity,
              height: 180.0,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    FlutterFlowTheme.of(context).bGCardPrimary1,
                    FlutterFlowTheme.of(context).bGCardPrimary2
                  ],
                  stops: [0.0, 1.0],
                  begin: AlignmentDirectional(-1.0, 0.0),
                  end: AlignmentDirectional(1.0, 0),
                ),
                borderRadius: BorderRadius.circular(6.0),
                border: Border.all(
                  color: FlutterFlowTheme.of(context).strokePrimary,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  whitelableapp_components_library_zjscap_util.wrapWithModel(
                    model: _model.secondaryButtonRoundModel,
                    updateCallback: () => safeSetState(() {}),
                    child: whitelableapp_components_library_zjscap
                        .SecondaryButtonRoundWidget(
                      buttonWidth: 44.0,
                      buttonHeight: 44.0,
                      isDisabled: false,
                      buttonBorderColor:
                          FlutterFlowTheme.of(context).strokeButtonSecondary,
                      icon: Icon(
                        Icons.add,
                        color: FlutterFlowTheme.of(context).iconPrimary,
                        size: 16.0,
                      ),
                      innerCircleColor:
                          FlutterFlowTheme.of(context).buttonSecondaryDefault,
                      padding: 5.0,
                      innerCircleBorderColor:
                          FlutterFlowTheme.of(context).buttonSecondaryDefault,
                      innerCircleShadow:
                          FlutterFlowTheme.of(context).dropShadowS2,
                      onTap: () async {
                        await widget.buttonAction?.call();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
