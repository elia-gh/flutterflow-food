import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'accordion_action_item_model.dart';
export 'accordion_action_item_model.dart';

class AccordionActionItemWidget extends StatefulWidget {
  const AccordionActionItemWidget({
    super.key,
    this.label,
    this.description,
    bool? isTextButton,
    this.buttonText,
    bool? isArrowVisible,
  })  : this.isTextButton = isTextButton ?? false,
        this.isArrowVisible = isArrowVisible ?? false;

  final String? label;
  final String? description;
  final bool isTextButton;
  final String? buttonText;
  final bool isArrowVisible;

  @override
  State<AccordionActionItemWidget> createState() =>
      _AccordionActionItemWidgetState();
}

class _AccordionActionItemWidgetState extends State<AccordionActionItemWidget> {
  late AccordionActionItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AccordionActionItemModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: 86.0,
      ),
      decoration: BoxDecoration(),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 20.0,
                  height: 20.0,
                  decoration: BoxDecoration(
                    color: Color(0x666F4E07),
                    shape: BoxShape.circle,
                  ),
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Opacity(
                    opacity: 0.4,
                    child: Icon(
                      FFIcons.kcheck1,
                      color: Colors.white,
                      size: 12.0,
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    constraints: BoxConstraints(
                      minHeight: 80.0,
                    ),
                    decoration: BoxDecoration(),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          valueOrDefault<String>(
                            widget!.label,
                            '[label]',
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.montserrat(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Colors.white,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                        ),
                        Text(
                          valueOrDefault<String>(
                            widget!.description,
                            '[description]',
                          ),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.montserrat(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0x99FFFFFF),
                                    fontSize: 10.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                        ),
                      ].divide(SizedBox(height: 2.0)),
                    ),
                  ),
                ),
                if (widget!.isArrowVisible)
                  Align(
                    alignment: AlignmentDirectional(1.0, 0.0),
                    child: Icon(
                      FFIcons.kcaretRight1,
                      color: Color(0xFFA38135),
                      size: 16.0,
                    ),
                  ),
              ].divide(SizedBox(width: 8.0)),
            ),
          ),
          if (widget!.buttonText != null && widget!.buttonText != '')
            Builder(
              builder: (context) {
                if (!widget!.isTextButton) {
                  return Container(
                    width: 80.0,
                    height: 22.0,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFF6F4E07),
                          Color(0xFFAE8932),
                          Color(0xFF6F4E07)
                        ],
                        stops: [0.0, 0.5, 1.0],
                        begin: AlignmentDirectional(1.0, 0.98),
                        end: AlignmentDirectional(-1.0, -0.98),
                      ),
                      borderRadius: BorderRadius.circular(58.0),
                    ),
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: Text(
                      valueOrDefault<String>(
                        widget!.buttonText,
                        '[buttonText]',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.montserrat(
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: Colors.white,
                            fontSize: 12.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                  );
                } else {
                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        valueOrDefault<String>(
                          widget!.buttonText,
                          '[buttonText]',
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.montserrat(
                                fontWeight: FontWeight.w500,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: Color(0xFFFFAA3A),
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios_sharp,
                        color: Color(0xFFFFAA3A),
                        size: 14.0,
                      ),
                    ].divide(SizedBox(width: 2.0)),
                  );
                }
              },
            ),
        ].divide(SizedBox(width: 8.0)),
      ),
    );
  }
}
