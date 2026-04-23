import '/buttons/link_button_with_icon/primary_link_button_dynamic/primary_link_button_dynamic_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'mindfulness_card_with_link_model.dart';
export 'mindfulness_card_with_link_model.dart';

class MindfulnessCardWithLinkWidget extends StatefulWidget {
  const MindfulnessCardWithLinkWidget({
    super.key,
    this.containerRadius,
    this.containerInnerPadding,
    this.imageSize,
    this.imageurl,
    this.label,
    this.labelFontSize,
    this.labelColor,
    this.containerBGColor,
    this.linkButtonWidth,
    this.linkButtonHeight,
    this.linkButtonName,
    this.linkButtonIsDisabled,
    this.linkButtonFontSize,
    this.linkButtonOnTap,
  });

  final double? containerRadius;
  final double? containerInnerPadding;
  final double? imageSize;
  final String? imageurl;
  final String? label;
  final double? labelFontSize;
  final Color? labelColor;
  final Color? containerBGColor;
  final double? linkButtonWidth;
  final double? linkButtonHeight;
  final String? linkButtonName;
  final bool? linkButtonIsDisabled;
  final int? linkButtonFontSize;
  final Future Function()? linkButtonOnTap;

  @override
  State<MindfulnessCardWithLinkWidget> createState() =>
      _MindfulnessCardWithLinkWidgetState();
}

class _MindfulnessCardWithLinkWidgetState
    extends State<MindfulnessCardWithLinkWidget> {
  late MindfulnessCardWithLinkModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MindfulnessCardWithLinkModel());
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
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).cardGradient1,
            FlutterFlowTheme.of(context).cardGradient2
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.containerRadius,
          12.0,
        )),
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokePrimary,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(valueOrDefault<double>(
          widget!.containerInnerPadding,
          8.0,
        )),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 14.0, 0.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.network(
                  widget!.imageurl!,
                  width: valueOrDefault<double>(
                    widget!.imageSize,
                    64.0,
                  ),
                  height: valueOrDefault<double>(
                    widget!.imageSize,
                    64.0,
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (widget!.label != null && widget!.label != '')
                    Text(
                      valueOrDefault<String>(
                        widget!.label,
                        '--',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: valueOrDefault<Color>(
                              widget!.labelColor,
                              FlutterFlowTheme.of(context).textPrimary,
                            ),
                            fontSize: valueOrDefault<double>(
                              widget!.labelFontSize,
                              16.0,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.normal,
                          ),
                    ),
                  wrapWithModel(
                    model: _model.primaryLinkButtonDynamicModel,
                    updateCallback: () => safeSetState(() {}),
                    child: PrimaryLinkButtonDynamicWidget(
                      buttonName: widget!.linkButtonName,
                      isDisabled: widget!.linkButtonIsDisabled,
                      buttonFontSize: widget!.linkButtonFontSize,
                      buttonIcon: Icon(
                        FFIcons.kcaretRight1,
                        color: FlutterFlowTheme.of(context).buttonPrimary1,
                        size: 16.0,
                      ),
                      isDisabledIcon: false,
                      onTap: () async {
                        await widget.linkButtonOnTap?.call();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
