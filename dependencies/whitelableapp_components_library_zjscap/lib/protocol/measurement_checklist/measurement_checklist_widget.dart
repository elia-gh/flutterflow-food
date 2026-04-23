import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/protocol/protocol_measurement_tile/protocol_measurement_tile_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'measurement_checklist_model.dart';
export 'measurement_checklist_model.dart';

class MeasurementChecklistWidget extends StatefulWidget {
  const MeasurementChecklistWidget({
    super.key,
    double? borderRadius,
    this.description,
    Color? containerbordercolor,
    this.onToggleOn,
    this.onToggleOff,
    this.checkboxBorderColor,
    this.title,
    this.icon,
    this.options,
    this.containerBGColorLeft,
    this.containerBGColorRight,
    this.checkedColor,
  })  : this.borderRadius = borderRadius ?? 18.0,
        this.containerbordercolor =
            containerbordercolor ?? const Color(0x4DFFFFFF);

  final double borderRadius;
  final String? description;
  final Color containerbordercolor;
  final Future Function()? onToggleOn;
  final Future Function()? onToggleOff;
  final Color? checkboxBorderColor;
  final String? title;
  final Widget? icon;
  final List<dynamic>? options;
  final Color? containerBGColorLeft;
  final Color? containerBGColorRight;
  final Color? checkedColor;

  @override
  State<MeasurementChecklistWidget> createState() =>
      _MeasurementChecklistWidgetState();
}

class _MeasurementChecklistWidgetState
    extends State<MeasurementChecklistWidget> {
  late MeasurementChecklistModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MeasurementChecklistModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Container(
      height: 301.93,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: 16.0,
            color: FlutterFlowTheme.of(context).dropShadowM,
            offset: Offset(
              4.0,
              4.0,
            ),
            spreadRadius: 0.0,
          )
        ],
        gradient: LinearGradient(
          colors: [
            valueOrDefault<Color>(
              widget!.containerBGColorLeft,
              FlutterFlowTheme.of(context).bGCardPrimary1,
            ),
            valueOrDefault<Color>(
              widget!.containerBGColorRight,
              FlutterFlowTheme.of(context).bGCardPrimary2,
            )
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.containerbordercolor,
            FlutterFlowTheme.of(context).strokePrimary,
          ),
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                wrapWithModel(
                  model: _model.iconButtonModel,
                  updateCallback: () => safeSetState(() {}),
                  child: IconButtonWidget(
                    buttonDiameter: 28.0,
                    borderColor: FlutterFlowTheme.of(context).strokeTertiary,
                    innerPadding: 1.0,
                    isGradient: true,
                    buttonIcon: Icon(
                      Icons.filter_1,
                      color: FlutterFlowTheme.of(context).iconSecondary,
                      size: 12.0,
                    ),
                    gradientColor1:
                        FlutterFlowTheme.of(context).bGPopupGradientTop,
                    gradientColor2:
                        FlutterFlowTheme.of(context).bGPopupGradientBottom,
                    isDisabled: false,
                    onTapAction: () async {},
                  ),
                ),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        valueOrDefault<String>(
                          widget!.title,
                          'Track measurements',
                        ),
                        style: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: FlutterFlowTheme.of(context).textPrimary,
                              fontSize: 16.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.normal,
                              lineHeight: 1.5,
                            ),
                      ),
                      Text(
                        valueOrDefault<String>(
                          widget!.description,
                          'Which measures would you like to track?',
                        ),
                        textAlign: TextAlign.justify,
                        maxLines: 2,
                        style: FlutterFlowTheme.of(context)
                            .labelMedium
                            .override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: FlutterFlowTheme.of(context).textSecondary,
                              letterSpacing: 0.0,
                            ),
                      ),
                    ],
                  ),
                ),
              ].divide(SizedBox(width: 12.0)),
            ),
            Container(
              height: 197.93,
              decoration: BoxDecoration(),
              child: Builder(
                builder: (context) {
                  final trackMeasurementsListRow =
                      FFAppState().trackMeasurementsList.toList();

                  return ListView.builder(
                    padding: EdgeInsets.zero,
                    primary: false,
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    itemCount: trackMeasurementsListRow.length,
                    itemBuilder: (context, trackMeasurementsListRowIndex) {
                      final trackMeasurementsListRowItem =
                          trackMeasurementsListRow[
                              trackMeasurementsListRowIndex];
                      return Container(
                        decoration: BoxDecoration(),
                        child: ProtocolMeasurementTileWidget(
                          key: Key(
                              'Keycjq_${trackMeasurementsListRowIndex}_of_${trackMeasurementsListRow.length}'),
                          checkBorderColor: valueOrDefault<Color>(
                            widget!.checkboxBorderColor,
                            FlutterFlowTheme.of(context).checkboxStroke,
                          ),
                          checkedColor: valueOrDefault<Color>(
                            widget!.checkedColor,
                            FlutterFlowTheme.of(context).buttonPrimaryDefault,
                          ),
                          checkboxInitialValue: getJsonField(
                            trackMeasurementsListRowItem,
                            r'''$.isSelected''',
                          ),
                          label: getJsonField(
                            trackMeasurementsListRowItem,
                            r'''$.label''',
                          ).toString(),
                          onToggleOn: () async {},
                          onToggleOff: () async {},
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ].divide(SizedBox(height: 12.0)),
        ),
      ),
    );
  }
}
