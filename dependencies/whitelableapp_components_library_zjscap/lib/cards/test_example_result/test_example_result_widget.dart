import '/buttons/button_round/secondary_button_round/secondary_button_round_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'test_example_result_model.dart';
export 'test_example_result_model.dart';

class TestExampleResultWidget extends StatefulWidget {
  const TestExampleResultWidget({
    super.key,
    this.label,
    Color? labelcolor,
    bool? hideLabel,
    this.imageURL,
    this.onTap,
    this.icon,
    this.subLabel,
    this.subLabelColor,
  })  : this.labelcolor = labelcolor ?? const Color(0xFF182248),
        this.hideLabel = hideLabel ?? true;

  final String? label;
  final Color labelcolor;
  final bool hideLabel;
  final String? imageURL;
  final Future Function()? onTap;
  final Widget? icon;
  final String? subLabel;
  final Color? subLabelColor;

  @override
  State<TestExampleResultWidget> createState() =>
      _TestExampleResultWidgetState();
}

class _TestExampleResultWidgetState extends State<TestExampleResultWidget> {
  late TestExampleResultModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TestExampleResultModel());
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
        await widget.onTap?.call();
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(0.0),
          shape: BoxShape.rectangle,
          border: Border.all(
            color: Colors.transparent,
            width: 2.0,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 14.0, 0.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: Container(
                      width: 44.0,
                      height: 44.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).strokeTertiary,
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(1.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.network(
                            valueOrDefault<String>(
                              widget!.imageURL,
                              'https://www.pdffiller.com/preview/38/796/38796398.png',
                            ),
                            width: 200.0,
                            height: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (!valueOrDefault<bool>(
                        widget!.hideLabel,
                        true,
                      ))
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
                                color: FlutterFlowTheme.of(context).textPrimary,
                                letterSpacing: 0.02,
                                fontWeight: FontWeight.w500,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .fontStyle,
                                lineHeight: 1.2,
                              ),
                        ),
                      Text(
                        valueOrDefault<String>(
                          widget!.subLabel,
                          'Full Report',
                        ),
                        style:
                            FlutterFlowTheme.of(context).labelMedium.override(
                                  font: GoogleFonts.montserrat(
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  color: valueOrDefault<Color>(
                                    widget!.subLabelColor,
                                    FlutterFlowTheme.of(context).secondaryText,
                                  ),
                                  letterSpacing: 0.02,
                                  fontWeight: FontWeight.w500,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                  lineHeight: 1.4,
                                ),
                      ),
                    ].divide(SizedBox(height: 4.0)),
                  ),
                ),
                wrapWithModel(
                  model: _model.secondaryButtonRoundModel,
                  updateCallback: () => safeSetState(() {}),
                  child: SecondaryButtonRoundWidget(
                    buttonWidth: 44.0,
                    buttonHeight: 44.0,
                    isDisabled: false,
                    buttonBorderColor:
                        FlutterFlowTheme.of(context).iconButtonOutline,
                    icon: widget!.icon!,
                    innerCircleColor:
                        FlutterFlowTheme.of(context).buttonSecondary,
                    padding: 6.0,
                    innerCircleBorderColor:
                        FlutterFlowTheme.of(context).buttonSecondary,
                    innerCircleShadow: Color(0x053A0C38),
                    onTap: () async {},
                  ),
                ),
              ].divide(SizedBox(width: 1.0)),
            ),
            Divider(
              height: 1.0,
              thickness: 1.0,
              color: Color(0xFF262D34),
            ),
          ].divide(SizedBox(height: 8.0)),
        ),
      ),
    );
  }
}
