import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'ai_settings_card_model.dart';
export 'ai_settings_card_model.dart';

class AiSettingsCardWidget extends StatefulWidget {
  const AiSettingsCardWidget({
    super.key,
    String? labelText,
    this.onTap,
    this.labelTextColor,
    this.labelTextSize,
    this.onPinAction,
    this.onRenameAction,
    this.onDeleteAction,
  }) : this.labelText = labelText ?? 'label text';

  final String labelText;
  final Future Function()? onTap;
  final Color? labelTextColor;
  final double? labelTextSize;
  final Future Function()? onPinAction;
  final Future Function()? onRenameAction;
  final Future Function()? onDeleteAction;

  @override
  State<AiSettingsCardWidget> createState() => _AiSettingsCardWidgetState();
}

class _AiSettingsCardWidgetState extends State<AiSettingsCardWidget> {
  late AiSettingsCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AiSettingsCardModel());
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
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 5.0, 0.0, 0.0),
          child: InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () async {
              await widget.onTap?.call();
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    await widget.onPinAction?.call();
                  },
                  child: Container(
                    width: MediaQuery.sizeOf(context).width * 0.2,
                    height: 45.0,
                    decoration: BoxDecoration(),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.push_pin_outlined,
                          color: FlutterFlowTheme.of(context).iconPrimary,
                          size: 16.0,
                        ),
                        Text(
                          'Pin',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                        ),
                      ].divide(SizedBox(height: 5.0)),
                    ),
                  ),
                ),
                SizedBox(
                  height: 45.0,
                  child: VerticalDivider(
                    thickness: 1.0,
                    color: Color(0x40FFFFFF),
                  ),
                ),
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    await widget.onRenameAction?.call();
                  },
                  child: Container(
                    width: MediaQuery.sizeOf(context).width * 0.2,
                    decoration: BoxDecoration(),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          FFIcons.kpencilsimple,
                          color: FlutterFlowTheme.of(context).iconPrimary,
                          size: 16.0,
                        ),
                        Text(
                          'Rename',
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                fontFamily: 'SF Pro Display',
                                package:
                                    'whitelableapp_components_library_zjscap',
                                color: FlutterFlowTheme.of(context).textPrimary,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.normal,
                              ),
                        ),
                      ].divide(SizedBox(height: 5.0)),
                    ),
                  ),
                ),
                SizedBox(
                  height: 45.0,
                  child: VerticalDivider(
                    thickness: 1.0,
                    color: Color(0x3FFFFFFF),
                  ),
                ),
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    await widget.onDeleteAction?.call();
                  },
                  child: Container(
                    width: MediaQuery.sizeOf(context).width * 0.2,
                    decoration: BoxDecoration(),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          FFIcons.ktrashSimple,
                          color: FlutterFlowTheme.of(context).iconPrimary,
                          size: 16.0,
                        ),
                        Text(
                          'Delete',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                        ),
                      ].divide(SizedBox(height: 5.0)),
                    ),
                  ),
                ),
              ].divide(SizedBox(width: 8.0)),
            ),
          ),
        ),
        Divider(
          thickness: 1.0,
          color: FlutterFlowTheme.of(context).gray300,
        ),
      ],
    );
  }
}
