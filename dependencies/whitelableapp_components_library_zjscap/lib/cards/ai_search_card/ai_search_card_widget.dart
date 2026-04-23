import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'ai_search_card_model.dart';
export 'ai_search_card_model.dart';

class AiSearchCardWidget extends StatefulWidget {
  const AiSearchCardWidget({
    super.key,
    String? labelText,
    this.onTap,
    this.leadingIcon,
    this.trailingIcon,
    this.labelTextColor,
    this.labelTextSize,
    this.leadingIconButtonHeight,
    this.leadingIconButtonWidth,
    this.onSettingsTap,
    this.onPinTap,
  }) : this.labelText = labelText ?? 'label text';

  final String labelText;
  final Future Function()? onTap;

  /// Icon displayed to the left of the label text (e.g.
  ///
  /// clock icon )
  final Widget? leadingIcon;

  /// right-side icon for actions
  final Widget? trailingIcon;

  final Color? labelTextColor;
  final double? labelTextSize;
  final double? leadingIconButtonHeight;
  final double? leadingIconButtonWidth;
  final Future Function()? onSettingsTap;
  final Future Function()? onPinTap;

  @override
  State<AiSearchCardWidget> createState() => _AiSearchCardWidgetState();
}

class _AiSearchCardWidgetState extends State<AiSearchCardWidget> {
  late AiSearchCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AiSearchCardModel());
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
      children: [
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(5.0, 0.0, 5.0, 0.0),
          child: InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () async {
              await widget.onTap?.call();
            },
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    width: MediaQuery.sizeOf(context).width * 0.85,
                    height: 40.0,
                    decoration: BoxDecoration(),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          child: Text(
                            valueOrDefault<String>(
                              widget!.labelText,
                              'Label Text',
                            ),
                            maxLines: 2,
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: valueOrDefault<Color>(
                                    widget!.labelTextColor,
                                    FlutterFlowTheme.of(context).textPrimary,
                                  ),
                                  fontSize: valueOrDefault<double>(
                                    widget!.labelTextSize,
                                    14.0,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.normal,
                                ),
                          ),
                        ),
                      ].divide(SizedBox(width: 8.0)),
                    ),
                  ),
                ),
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    await widget.onPinTap?.call();
                  },
                  child: Container(
                    width: MediaQuery.sizeOf(context).width * 0.1,
                    decoration: BoxDecoration(),
                    child: Icon(
                      Icons.push_pin_outlined,
                      color: FlutterFlowTheme.of(context).iconSecondary,
                      size: 16.0,
                    ),
                  ),
                ),
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    await widget.onSettingsTap?.call();
                  },
                  child: Container(
                    width: MediaQuery.sizeOf(context).width * 0.1,
                    decoration: BoxDecoration(),
                    child: Icon(
                      FFIcons.kdotsThreeVertical,
                      color: FlutterFlowTheme.of(context).iconSecondary,
                      size: 16.0,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Divider(
          thickness: 1.0,
          color: FlutterFlowTheme.of(context).gray300,
        ),
      ].divide(SizedBox(height: 0.0)),
    );
  }
}
