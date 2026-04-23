import '/buttons/link_button_with_icon/primary_link_button_dynamic/primary_link_button_dynamic_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'card_with_link_model.dart';
export 'card_with_link_model.dart';

class CardWithLinkWidget extends StatefulWidget {
  const CardWithLinkWidget({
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
  State<CardWithLinkWidget> createState() => _CardWithLinkWidgetState();
}

class _CardWithLinkWidgetState extends State<CardWithLinkWidget> {
  late CardWithLinkModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CardWithLinkModel());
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
        color: valueOrDefault<Color>(
          widget!.containerBGColor,
          Colors.white,
        ),
        borderRadius: BorderRadius.circular(valueOrDefault<double>(
          widget!.containerRadius,
          12.0,
        )),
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
                      buttonIcon: null,
                      isDisabledIcon: true,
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
