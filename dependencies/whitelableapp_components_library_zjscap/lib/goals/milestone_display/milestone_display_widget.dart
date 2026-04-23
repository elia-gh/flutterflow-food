import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'milestone_display_model.dart';
export 'milestone_display_model.dart';

class MilestoneDisplayWidget extends StatefulWidget {
  const MilestoneDisplayWidget({
    super.key,
    this.width,
    this.height,
    this.bgColor,
    this.bgRadius,
    this.text,
    this.iconLeft,
    this.iconRight,
    this.borderColor,
    this.padding,
    this.textSize,
    this.textColor,
    this.iconLeftAction,
    this.iconRightAction,
  });

  final double? width;
  final double? height;
  final Color? bgColor;
  final double? bgRadius;
  final String? text;
  final Widget? iconLeft;
  final Widget? iconRight;
  final Color? borderColor;
  final double? padding;
  final double? textSize;
  final Color? textColor;
  final Future Function()? iconLeftAction;
  final Future Function()? iconRightAction;

  @override
  State<MilestoneDisplayWidget> createState() => _MilestoneDisplayWidgetState();
}

class _MilestoneDisplayWidgetState extends State<MilestoneDisplayWidget> {
  late MilestoneDisplayModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MilestoneDisplayModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
          0.0,
          valueOrDefault<double>(
            widget!.padding,
            12.0,
          ),
          valueOrDefault<double>(
            widget!.padding,
            12.0,
          ),
          valueOrDefault<double>(
            widget!.padding,
            12.0,
          )),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Text(
              valueOrDefault<String>(
                widget!.text,
                'Define clear objectives',
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    color: valueOrDefault<Color>(
                      widget!.textColor,
                      FlutterFlowTheme.of(context).textPrimary,
                    ),
                    fontSize: valueOrDefault<double>(
                      widget!.textSize,
                      16.0,
                    ),
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.normal,
                    lineHeight: 1.5,
                  ),
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  await widget.iconLeftAction?.call();
                },
                child: widget!.iconLeft!,
              ),
              InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  await widget.iconRightAction?.call();
                },
                child: widget!.iconRight!,
              ),
            ].divide(SizedBox(width: 16.0)),
          ),
        ].divide(SizedBox(width: 4.0)),
      ),
    );
  }
}
