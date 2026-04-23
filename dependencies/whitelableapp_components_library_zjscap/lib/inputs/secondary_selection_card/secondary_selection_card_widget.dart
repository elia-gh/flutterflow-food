import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'secondary_selection_card_model.dart';
export 'secondary_selection_card_model.dart';

class SecondarySelectionCardWidget extends StatefulWidget {
  const SecondarySelectionCardWidget({
    super.key,
    required this.onTap,
    required this.title,
    bool? isSelected,
    this.width,
    this.height,
  }) : this.isSelected = isSelected ?? false;

  final Future Function()? onTap;
  final String? title;
  final bool isSelected;
  final double? width;
  final double? height;

  @override
  State<SecondarySelectionCardWidget> createState() =>
      _SecondarySelectionCardWidgetState();
}

class _SecondarySelectionCardWidgetState
    extends State<SecondarySelectionCardWidget> {
  late SecondarySelectionCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SecondarySelectionCardModel());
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
        width: widget!.width,
        height: widget!.height,
        decoration: BoxDecoration(
          color: valueOrDefault<Color>(
            widget!.isSelected
                ? FlutterFlowTheme.of(context).secondaryBackground
                : FlutterFlowTheme.of(context).strokeSecondary,
            FlutterFlowTheme.of(context).strokeSecondary,
          ),
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: valueOrDefault<Color>(
              widget!.isSelected
                  ? FlutterFlowTheme.of(context).buttonPrimary1
                  : FlutterFlowTheme.of(context).strokeSecondary,
              FlutterFlowTheme.of(context).strokeSecondary,
            ),
            width: 1.0,
          ),
        ),
        alignment: AlignmentDirectional(0.0, 0.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              valueOrDefault<String>(
                widget!.title,
                'Title',
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    color: FlutterFlowTheme.of(context).textPrimary,
                    fontSize: 16.0,
                    letterSpacing: 0.0,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
