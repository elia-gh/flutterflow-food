import '/buttons/button_round/secondary_button_round/secondary_button_round_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'test_result_bottomsheet_model.dart';
export 'test_result_bottomsheet_model.dart';

class TestResultBottomsheetWidget extends StatefulWidget {
  const TestResultBottomsheetWidget({
    super.key,
    this.label,
    this.labelSize,
    this.labelColor,
    this.date,
    this.leadingIcon,
    this.trailingIcon,
    this.fileURL,
    this.fileType,
    this.fileName,
    this.imageURL,
  });

  final String? label;
  final double? labelSize;
  final Color? labelColor;
  final DateTime? date;

  /// left icon
  final Widget? leadingIcon;

  /// right icon
  final Widget? trailingIcon;

  final String? fileURL;
  final String? fileType;
  final String? fileName;
  final String? imageURL;

  @override
  State<TestResultBottomsheetWidget> createState() =>
      _TestResultBottomsheetWidgetState();
}

class _TestResultBottomsheetWidgetState
    extends State<TestResultBottomsheetWidget> {
  late TestResultBottomsheetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TestResultBottomsheetModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(),
      child: Column(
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
                    gradient: LinearGradient(
                      colors: [
                        FlutterFlowTheme.of(context).bGPopupGradientTop,
                        FlutterFlowTheme.of(context).bGPopupGradientBottom
                      ],
                      stops: [0.0, 1.0],
                      begin: AlignmentDirectional(0.0, -1.0),
                      end: AlignmentDirectional(0, 1.0),
                    ),
                    borderRadius: BorderRadius.circular(50.0),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 375.0,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  FlutterFlowTheme.of(context).bGPopupGradientTop,
                  FlutterFlowTheme.of(context).bGPopupGradientBottom
                ],
                stops: [0.0, 1.0],
                begin: AlignmentDirectional(0.0, -1.0),
                end: AlignmentDirectional(0, 1.0),
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.0),
                topRight: Radius.circular(16.0),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              valueOrDefault<String>(
                                widget!.label,
                                'CPET RESULT',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .override(
                                    font: GoogleFonts.montserrat(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    color: valueOrDefault<Color>(
                                      widget!.labelColor,
                                      FlutterFlowTheme.of(context).textPrimary,
                                    ),
                                    fontSize: valueOrDefault<double>(
                                      widget!.labelSize,
                                      20.0,
                                    ),
                                    letterSpacing: 0.02,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                    lineHeight: 1.2,
                                  ),
                            ),
                            Text(
                              dateTimeFormat("d \'of\' MMMM, y", widget!.date),
                              style: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .override(
                                    font: GoogleFonts.montserrat(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.02,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                    lineHeight: 1.4,
                                  ),
                            ),
                          ].divide(SizedBox(height: 2.0)),
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Align(
                            alignment: AlignmentDirectional(1.0, -1.0),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await downloadFile(
                                  filename: (String title, String fileType) {
                                    return title
                                            .replaceAll(" ", "_")
                                            .toLowerCase() +
                                        "." +
                                        fileType;
                                  }(
                                      valueOrDefault<String>(
                                        widget!.fileName,
                                        'CPET Result',
                                      ),
                                      widget!.fileURL!),
                                  url: valueOrDefault<String>(
                                    widget!.fileURL,
                                    'https://poropointfreeport.gov.ph/wp-content/uploads/2023/02/PPFZ-Local-Purchase-Form.pdf',
                                  ),
                                );
                              },
                              child: wrapWithModel(
                                model: _model.secondaryButtonRoundModel1,
                                updateCallback: () => safeSetState(() {}),
                                child: SecondaryButtonRoundWidget(
                                  buttonWidth: 36.0,
                                  buttonHeight: 36.0,
                                  isDisabled: false,
                                  buttonBorderColor:
                                      FlutterFlowTheme.of(context)
                                          .iconButtonOutline,
                                  icon: widget!.trailingIcon!,
                                  innerCircleColor: FlutterFlowTheme.of(context)
                                      .buttonSecondary,
                                  padding: 4.0,
                                  innerCircleBorderColor:
                                      FlutterFlowTheme.of(context)
                                          .buttonSecondary,
                                  innerCircleShadow: Color(0x053A0C38),
                                  onTap: () async {},
                                ),
                              ),
                            ),
                          ),
                          Align(
                            alignment: AlignmentDirectional(1.0, -1.0),
                            child: Builder(
                              builder: (context) => InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  await Share.share(
                                    valueOrDefault<String>(
                                      widget!.fileURL,
                                      'https://poropointfreeport.gov.ph/wp-content/uploads/2023/02/PPFZ-Local-Purchase-Form.pdf',
                                    ),
                                    sharePositionOrigin:
                                        getWidgetBoundingBox(context),
                                  );
                                },
                                child: wrapWithModel(
                                  model: _model.secondaryButtonRoundModel2,
                                  updateCallback: () => safeSetState(() {}),
                                  child: SecondaryButtonRoundWidget(
                                    buttonWidth: 36.0,
                                    buttonHeight: 36.0,
                                    isDisabled: false,
                                    buttonBorderColor:
                                        FlutterFlowTheme.of(context)
                                            .iconButtonOutline,
                                    icon: widget!.leadingIcon!,
                                    innerCircleColor:
                                        FlutterFlowTheme.of(context)
                                            .buttonSecondary,
                                    padding: 4.0,
                                    innerCircleBorderColor:
                                        FlutterFlowTheme.of(context)
                                            .buttonSecondary,
                                    innerCircleShadow: Color(0x053A0C38),
                                    onTap: () async {},
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ].divide(SizedBox(width: 6.0)),
                      ),
                    ].divide(SizedBox(width: 4.0)),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Container(
                        width: double.infinity,
                        height: 627.0,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFF2E211B), Color(0xFF191817)],
                            stops: [0.0, 1.0],
                            begin: AlignmentDirectional(0.0, -1.0),
                            end: AlignmentDirectional(0, 1.0),
                          ),
                          borderRadius: BorderRadius.circular(16.0),
                          border: Border.all(
                            color: Color(0x08FFFFFF),
                            width: 2.0,
                          ),
                        ),
                        child: Builder(
                          builder: (context) {
                            if (widget!.fileType != null &&
                                widget!.fileType != '') {
                              return ClipRRect(
                                borderRadius: BorderRadius.circular(8.0),
                                child: Image.network(
                                  valueOrDefault<String>(
                                    widget!.imageURL,
                                    'https://images.unsplash.com/photo-1648245966023-290760953bbf?q=80&w=774&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                                  ),
                                  width: double.infinity,
                                  height: 200.0,
                                  fit: BoxFit.contain,
                                ),
                              );
                            } else {
                              return ClipRRect(
                                borderRadius: BorderRadius.circular(8.0),
                                child: Image.network(
                                  valueOrDefault<String>(
                                    widget!.imageURL,
                                    'https://images.unsplash.com/photo-1648245966023-290760953bbf?q=80&w=774&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                                  ),
                                  width: double.infinity,
                                  height: 200.0,
                                  fit: BoxFit.contain,
                                ),
                              );
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ].divide(SizedBox(height: 16.0)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
