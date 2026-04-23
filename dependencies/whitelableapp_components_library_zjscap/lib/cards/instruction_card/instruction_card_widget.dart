import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'instruction_card_model.dart';
export 'instruction_card_model.dart';

class InstructionCardWidget extends StatefulWidget {
  const InstructionCardWidget({
    super.key,
    required this.cardLabel,
    this.onCardTapAction,
    required this.number,
    double? numberFontSize,
    double? descriptionFontSize,
    this.descriptionColor,
    this.numberColor,
    bool? showDivider,
  })  : this.numberFontSize = numberFontSize ?? 32.0,
        this.descriptionFontSize = descriptionFontSize ?? 16.0,
        this.showDivider = showDivider ?? false;

  final String? cardLabel;
  final Future Function()? onCardTapAction;
  final double? number;
  final double numberFontSize;
  final double descriptionFontSize;
  final Color? descriptionColor;
  final Color? numberColor;
  final bool showDivider;

  @override
  State<InstructionCardWidget> createState() => _InstructionCardWidgetState();
}

class _InstructionCardWidgetState extends State<InstructionCardWidget> {
  late InstructionCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => InstructionCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        await widget.onCardTapAction?.call();
      },
      child: Container(
        decoration: BoxDecoration(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 8.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        valueOrDefault<String>(
                          widget!.number?.toString(),
                          '1',
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: valueOrDefault<Color>(
                                widget!.numberColor,
                                FlutterFlowTheme.of(context).primaryText,
                              ),
                              fontSize: valueOrDefault<double>(
                                widget!.numberFontSize,
                                32.0,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.normal,
                            ),
                      ),
                      Text(
                        '.',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: valueOrDefault<Color>(
                                widget!.numberColor,
                                FlutterFlowTheme.of(context).primaryText,
                              ),
                              fontSize: valueOrDefault<double>(
                                widget!.numberFontSize,
                                32.0,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.normal,
                            ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    5.0, 2.0, 0.0, 0.0),
                                child: Text(
                                  valueOrDefault<String>(
                                    widget!.cardLabel,
                                    'Poach eggs using your favourite method. Meanwhile cut the avocados in half and remove the stones.',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SF Pro Display',
                                        package:
                                            'whitelableapp_components_library_zjscap',
                                        color: valueOrDefault<Color>(
                                          widget!.descriptionColor,
                                          FlutterFlowTheme.of(context)
                                              .primaryText,
                                        ),
                                        fontSize: valueOrDefault<double>(
                                          widget!.descriptionFontSize,
                                          16.0,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.normal,
                                        lineHeight: 1.5,
                                      ),
                                ),
                              ),
                            ].divide(SizedBox(height: 2.0)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ].divide(SizedBox(width: 12.0)).addToEnd(SizedBox(width: 12.0)),
              ),
            ),
            if (widget!.showDivider)
              Divider(
                height: 1.0,
                thickness: 1.0,
                color: FlutterFlowTheme.of(context).alternate,
              ),
          ],
        ),
      ),
    );
  }
}
