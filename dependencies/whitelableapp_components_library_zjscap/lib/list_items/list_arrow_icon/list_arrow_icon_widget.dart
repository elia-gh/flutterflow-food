import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'list_arrow_icon_model.dart';
export 'list_arrow_icon_model.dart';

class ListArrowIconWidget extends StatefulWidget {
  const ListArrowIconWidget({
    super.key,
    this.text,
    this.iconBorderSize,
    this.icon,
    this.onTap,
    bool? hasIcon,
    bool? hasSubtext,
    this.subtext,
    this.subtextSize,
    this.subtextColor,
    this.textSize,
    this.textColor,
    this.iconContainerSize,
    this.iconSize,
    bool? noIcon,
  })  : this.hasIcon = hasIcon ?? false,
        this.hasSubtext = hasSubtext ?? false,
        this.noIcon = noIcon ?? false;

  final String? text;
  final double? iconBorderSize;
  final String? icon;
  final Future Function()? onTap;
  final bool hasIcon;
  final bool hasSubtext;
  final String? subtext;
  final double? subtextSize;
  final Color? subtextColor;
  final double? textSize;
  final Color? textColor;
  final double? iconContainerSize;
  final double? iconSize;
  final bool noIcon;

  @override
  State<ListArrowIconWidget> createState() => _ListArrowIconWidgetState();
}

class _ListArrowIconWidgetState extends State<ListArrowIconWidget> {
  late ListArrowIconModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListArrowIconModel());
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
          Container(
            width: valueOrDefault<double>(
              widget!.iconBorderSize,
              48.0,
            ),
            height: valueOrDefault<double>(
              widget!.iconBorderSize,
              48.0,
            ),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: FlutterFlowTheme.of(context).strokeTertiary,
                width: 1.0,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(5.0),
              child: Container(
                width: valueOrDefault<double>(
                  widget!.iconContainerSize,
                  40.0,
                ),
                height: valueOrDefault<double>(
                  widget!.iconContainerSize,
                  40.0,
                ),
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 4.0,
                      color: FlutterFlowTheme.of(context).dropShadowM,
                      offset: Offset(
                        2.0,
                        2.0,
                      ),
                    )
                  ],
                  shape: BoxShape.circle,
                ),
                alignment: AlignmentDirectional(0.0, 0.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.network(
                    widget!.icon!,
                    width: widget!.iconSize,
                    height: widget!.iconSize,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          Flexible(
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      valueOrDefault<String>(
                        widget!.text,
                        'Item',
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
                          ),
                    ),
                    Text(
                      valueOrDefault<String>(
                        widget!.subtext,
                        'General mood: Neutral',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: valueOrDefault<Color>(
                              widget!.subtextColor,
                              FlutterFlowTheme.of(context).textSecondary,
                            ),
                            fontSize: valueOrDefault<double>(
                              widget!.subtextSize,
                              14.0,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.normal,
                          ),
                    ),
                  ].divide(SizedBox(height: 2.0)),
                ),
                if (!widget!.noIcon)
                  Icon(
                    FFIcons.kcaretRight1,
                    color: FlutterFlowTheme.of(context).iconSecondary,
                    size: 16.0,
                  ),
              ],
            ),
          ),
        ].divide(SizedBox(width: 12.0)),
      ),
    );
  }
}
