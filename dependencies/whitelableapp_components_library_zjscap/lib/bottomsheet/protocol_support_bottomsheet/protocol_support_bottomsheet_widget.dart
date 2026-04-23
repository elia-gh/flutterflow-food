import '/buttons/button/primary_button/primary_button_widget.dart';
import '/buttons/button_with_two_icons/primary_button_leadingicon/primary_button_leadingicon_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'protocol_support_bottomsheet_model.dart';
export 'protocol_support_bottomsheet_model.dart';

class ProtocolSupportBottomsheetWidget extends StatefulWidget {
  const ProtocolSupportBottomsheetWidget({
    super.key,
    this.bottomSheetDescription,
    String? bottomSheetLabel,
    this.cardLabelFontColor,
    this.subcardLabelFontColor,
    this.labelFontSize,
    this.sublabelFontSize,
    this.bgColor,
    this.bgBorderColor,
    this.borderRadius,
    this.buttonWidth,
    this.buttonHeight,
    this.primaryButtonName,
    this.buttonFontSize,
    this.primaryButtonAction,
    double? imageSize,
    this.aboutSupportJson,
    this.playIntroButtonAction,
  })  : this.bottomSheetLabel = bottomSheetLabel ?? 'labeltext',
        this.imageSize = imageSize ?? 64.0;

  /// Description
  final String? bottomSheetDescription;

  final String bottomSheetLabel;
  final Color? cardLabelFontColor;
  final Color? subcardLabelFontColor;
  final double? labelFontSize;
  final double? sublabelFontSize;
  final Color? bgColor;
  final Color? bgBorderColor;
  final double? borderRadius;
  final double? buttonWidth;
  final double? buttonHeight;
  final String? primaryButtonName;
  final int? buttonFontSize;
  final Future Function()? primaryButtonAction;
  final double imageSize;
  final dynamic aboutSupportJson;
  final Future Function()? playIntroButtonAction;

  @override
  State<ProtocolSupportBottomsheetWidget> createState() =>
      _ProtocolSupportBottomsheetWidgetState();
}

class _ProtocolSupportBottomsheetWidgetState
    extends State<ProtocolSupportBottomsheetWidget> {
  late ProtocolSupportBottomsheetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProtocolSupportBottomsheetModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 8.0),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 64.0,
                height: 4.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  borderRadius: BorderRadius.circular(50.0),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                FlutterFlowTheme.of(context).bGPopupGradientTop,
                FlutterFlowTheme.of(context).bGPopupGradientBottom
              ],
              stops: [1.0, 1.0],
              begin: AlignmentDirectional(0.0, 1.0),
              end: AlignmentDirectional(0, -1.0),
            ),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.0),
              topRight: Radius.circular(16.0),
            ),
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 24.0, 16.0, 24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      valueOrDefault<String>(
                        widget!.bottomSheetLabel,
                        'About',
                      ),
                      style: FlutterFlowTheme.of(context)
                          .headlineMedium
                          .override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: FlutterFlowTheme.of(context).textPrimary,
                            fontSize: 20.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                    wrapWithModel(
                      model: _model.primaryButtonModel,
                      updateCallback: () => safeSetState(() {}),
                      child: PrimaryButtonWidget(
                        buttonWidth: valueOrDefault<double>(
                          widget!.buttonWidth,
                          50.0,
                        ),
                        buttonHeight: valueOrDefault<double>(
                          widget!.buttonHeight,
                          36.0,
                        ),
                        buttonName: valueOrDefault<String>(
                          widget!.primaryButtonName,
                          'Done',
                        ),
                        isDisabled: false,
                        buttonFontSize: valueOrDefault<double>(
                          widget!.buttonFontSize?.toDouble(),
                          16.0,
                        ),
                        onTap: () async {
                          await widget.primaryButtonAction?.call();
                        },
                      ),
                    ),
                  ],
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Container(
                    width: 140.0,
                    height: 140.0,
                    child: Stack(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(100.0),
                          child: Image.network(
                            valueOrDefault<String>(
                              getJsonField(
                                widget!.aboutSupportJson,
                                r'''$.avatarUrl''',
                              )?.toString(),
                              'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxMXx8cHJvZmlsZXxlbnwwfHx8fDE3NTI5OTk1MzZ8MA&ixlib=rb-4.1.0&q=80&w=1080',
                            ),
                            width: valueOrDefault<double>(
                              widget!.imageSize,
                              140.0,
                            ),
                            height: valueOrDefault<double>(
                              widget!.imageSize,
                              140.0,
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                        Container(
                          width: valueOrDefault<double>(
                            widget!.imageSize,
                            140.0,
                          ),
                          height: valueOrDefault<double>(
                            widget!.imageSize,
                            140.0,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: FlutterFlowTheme.of(context).strokeWhite,
                              width: 6.22,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          valueOrDefault<String>(
                            getJsonField(
                              widget!.aboutSupportJson,
                              r'''$.name''',
                            )?.toString(),
                            'John Doe',
                          ),
                          style: FlutterFlowTheme.of(context)
                              .labelMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color: FlutterFlowTheme.of(context).textPrimary,
                                fontSize: 18.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          valueOrDefault<String>(
                            getJsonField(
                              widget!.aboutSupportJson,
                              r'''$.credentials''',
                            )?.toString(),
                            'PHD, MSBA, MSCS',
                          ),
                          style: FlutterFlowTheme.of(context)
                              .customTextStyle4
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color: FlutterFlowTheme.of(context).textPrimary,
                                fontSize: 12.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.normal,
                              ),
                        ),
                      ],
                    ),
                  ].divide(SizedBox(height: 6.0)),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    wrapWithModel(
                      model: _model.primaryButtonLeadingiconModel,
                      updateCallback: () => safeSetState(() {}),
                      child: PrimaryButtonLeadingiconWidget(
                        buttonWidth: MediaQuery.sizeOf(context).width * 0.85,
                        buttonHeight: 44.0,
                        buttonName: 'Intro',
                        isDisabled: false,
                        buttonFontSize: 16,
                        icon: Icon(
                          Icons.play_arrow_outlined,
                          color: FlutterFlowTheme.of(context).info,
                          size: 24.0,
                        ),
                        buttonBorderColor:
                            FlutterFlowTheme.of(context).strokeButtonSecondary,
                        innerPadding: 4.0,
                        onTap: () async {
                          await widget.playIntroButtonAction?.call();
                        },
                      ),
                    ),
                  ],
                ),
                Container(
                  width: double.infinity,
                  height: 251.7,
                  decoration: BoxDecoration(),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          valueOrDefault<String>(
                            getJsonField(
                              widget!.aboutSupportJson,
                              r'''$.bio''',
                            )?.toString(),
                            'Description',
                          ),
                          textAlign: TextAlign.justify,
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color:
                                    FlutterFlowTheme.of(context).textSecondary,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.normal,
                              ),
                        ),
                      ].divide(SizedBox(height: 10.0)),
                    ),
                  ),
                ),
              ].divide(SizedBox(height: 24.0)),
            ),
          ),
        ),
      ],
    );
  }
}
