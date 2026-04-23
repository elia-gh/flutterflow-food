import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'list_arrow_model.dart';
export 'list_arrow_model.dart';

class ListArrowWidget extends StatefulWidget {
  const ListArrowWidget({
    super.key,
    this.text,
    this.iconContainerSize,
    this.textSize,
    this.textColor,
  });

  final String? text;
  final double? iconContainerSize;
  final double? textSize;
  final Color? textColor;

  @override
  State<ListArrowWidget> createState() => _ListArrowWidgetState();
}

class _ListArrowWidgetState extends State<ListArrowWidget> {
  late ListArrowModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListArrowModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 12.0, 12.0),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            valueOrDefault<String>(
              widget!.text,
              'Item',
            ),
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'SF Pro Display',
                  package: 'whitelableapp_components_library_zjscap',
                  color: FlutterFlowTheme.of(context).textPrimary,
                  fontSize: 14.0,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w300,
                ),
          ),
          Icon(
            Icons.arrow_forward_ios_rounded,
            color: FlutterFlowTheme.of(context).iconSecondary,
            size: 16.0,
          ),
        ].divide(SizedBox(width: 12.0)),
      ),
    );
  }
}
