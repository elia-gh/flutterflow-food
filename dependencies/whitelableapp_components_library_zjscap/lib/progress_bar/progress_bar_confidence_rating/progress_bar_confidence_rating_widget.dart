import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'progress_bar_confidence_rating_model.dart';
export 'progress_bar_confidence_rating_model.dart';

class ProgressBarConfidenceRatingWidget extends StatefulWidget {
  const ProgressBarConfidenceRatingWidget({
    super.key,
    this.barColor,
    this.bgColor,
    this.progress,
    this.lowLabel,
    this.moderateLabel,
    this.highLabel,
    this.lowIcon,
    this.moderateIcon,
    this.highIcon,
    this.description,
    this.descriptionColor,
    this.value,
  });

  final Color? barColor;
  final Color? bgColor;
  final double? progress;
  final String? lowLabel;
  final String? moderateLabel;
  final String? highLabel;
  final Widget? lowIcon;
  final Widget? moderateIcon;
  final Widget? highIcon;
  final String? description;
  final Color? descriptionColor;
  final String? value;

  @override
  State<ProgressBarConfidenceRatingWidget> createState() =>
      _ProgressBarConfidenceRatingWidgetState();
}

class _ProgressBarConfidenceRatingWidgetState
    extends State<ProgressBarConfidenceRatingWidget> {
  late ProgressBarConfidenceRatingModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProgressBarConfidenceRatingModel());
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
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    width: 12.0,
                    height: 12.0,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFF6F4E07),
                          Color(0xFFAE8932),
                          Color(0xFF6F4E07)
                        ],
                        stops: [0.0, 0.48, 0.98],
                        begin: AlignmentDirectional(1.0, 0.98),
                        end: AlignmentDirectional(-1.0, -0.98),
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: widget!.lowIcon!,
                    ),
                  ),
                  Text(
                    valueOrDefault<String>(
                      widget!.lowLabel,
                      'Low',
                    ),
                    textAlign: TextAlign.start,
                    style: FlutterFlowTheme.of(context).labelMedium.override(
                          font: GoogleFonts.montserrat(
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelMedium
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).textPrimary,
                          fontSize: 12.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                          fontStyle: FlutterFlowTheme.of(context)
                              .labelMedium
                              .fontStyle,
                          lineHeight: 1.4,
                        ),
                  ),
                ].divide(SizedBox(width: 6.0)),
              ),
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    width: 12.0,
                    height: 12.0,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFF6F4E07),
                          Color(0xFFAE8932),
                          Color(0xFF6F4E07)
                        ],
                        stops: [0.0, 0.48, 0.98],
                        begin: AlignmentDirectional(1.0, 0.98),
                        end: AlignmentDirectional(-1.0, -0.98),
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: widget!.moderateIcon!,
                    ),
                  ),
                  Text(
                    valueOrDefault<String>(
                      widget!.moderateLabel,
                      'Moderate',
                    ),
                    textAlign: TextAlign.start,
                    style: FlutterFlowTheme.of(context).labelMedium.override(
                          font: GoogleFonts.montserrat(
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelMedium
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).textPrimary,
                          fontSize: 12.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                          fontStyle: FlutterFlowTheme.of(context)
                              .labelMedium
                              .fontStyle,
                          lineHeight: 1.4,
                        ),
                  ),
                ].divide(SizedBox(width: 6.0)),
              ),
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    width: 12.0,
                    height: 12.0,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFF6F4E07),
                          Color(0xFFAE8932),
                          Color(0xFF6F4E07)
                        ],
                        stops: [0.0, 0.48, 0.98],
                        begin: AlignmentDirectional(1.0, 0.98),
                        end: AlignmentDirectional(-1.0, -0.98),
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: widget!.highIcon!,
                    ),
                  ),
                  Text(
                    valueOrDefault<String>(
                      widget!.highLabel,
                      'High',
                    ),
                    textAlign: TextAlign.start,
                    style: FlutterFlowTheme.of(context).labelMedium.override(
                          font: GoogleFonts.montserrat(
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelMedium
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).textPrimary,
                          fontSize: 12.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                          fontStyle: FlutterFlowTheme.of(context)
                              .labelMedium
                              .fontStyle,
                          lineHeight: 1.4,
                        ),
                  ),
                ].divide(SizedBox(width: 6.0)),
              ),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: Stack(
                  children: [
                    Container(
                      width: MediaQuery.sizeOf(context).width * 1.0,
                      height: 16.0,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(6.0),
                        border: Border.all(
                          color: FlutterFlowTheme.of(context).strokeTertiary,
                        ),
                      ),
                    ),
                    Container(
                      width: () {
                        if (widget!.value == 'High') {
                          return MediaQuery.sizeOf(context).width;
                        } else if (widget!.value == 'Moderate') {
                          return (MediaQuery.sizeOf(context).width * 0.5);
                        } else {
                          return 0.0;
                        }
                      }(),
                      height: 16.0,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFFC3A152), Color(0xFF8B681E)],
                          stops: [0.0, 1.0],
                          begin: AlignmentDirectional(0.0, -1.0),
                          end: AlignmentDirectional(0, 1.0),
                        ),
                        borderRadius: BorderRadius.circular(6.0),
                        border: Border.all(
                          color: FlutterFlowTheme.of(context).strokeTertiary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Opacity(
            opacity: 0.6,
            child: Text(
              valueOrDefault<String>(
                widget!.description,
                'We have minimal information to provide confidence in this score',
              ),
              style: FlutterFlowTheme.of(context).labelMedium.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    color: FlutterFlowTheme.of(context).primaryText,
                    fontSize: 10.0,
                    letterSpacing: 0.0,
                  ),
            ),
          ),
        ].divide(SizedBox(height: 4.0)),
      ),
    );
  }
}
