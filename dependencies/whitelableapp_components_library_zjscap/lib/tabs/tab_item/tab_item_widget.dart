import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'tab_item_model.dart';
export 'tab_item_model.dart';

class TabItemWidget extends StatefulWidget {
  const TabItemWidget({
    super.key,
    this.tabItem,
    this.bgColor,
    required this.textColor,
    bool? hasBg,
    this.tabHeight,
    this.bgGradient1,
    this.bgGradient2,
  }) : this.hasBg = hasBg ?? false;

  final String? tabItem;
  final Color? bgColor;
  final Color? textColor;
  final bool hasBg;
  final double? tabHeight;
  final Color? bgGradient1;
  final Color? bgGradient2;

  @override
  State<TabItemWidget> createState() => _TabItemWidgetState();
}

class _TabItemWidgetState extends State<TabItemWidget> {
  late TabItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TabItemModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget!.tabHeight,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: 4.0,
            color: widget!.hasBg
                ? FlutterFlowTheme.of(context).dropShadowS2
                : Colors.transparent,
            offset: Offset(
              2.0,
              2.0,
            ),
          )
        ],
        gradient: LinearGradient(
          colors: [
            valueOrDefault<Color>(
              widget!.bgGradient1,
              FlutterFlowTheme.of(context).bGCardPrimary1,
            ),
            valueOrDefault<Color>(
              widget!.bgGradient2,
              FlutterFlowTheme.of(context).bGCardPrimary2,
            )
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(100.0),
      ),
      child: Opacity(
        opacity: 0.6,
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(16.0, 8.0, 16.0, 8.0),
          child: Text(
            valueOrDefault<String>(
              widget!.tabItem,
              'Item',
            ),
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'SF Pro Display',
                  package: 'whitelableapp_components_library_zjscap',
                  color: valueOrDefault<Color>(
                    widget!.textColor,
                    FlutterFlowTheme.of(context).textPrimary,
                  ),
                  letterSpacing: 0.0,
                ),
          ),
        ),
      ),
    );
  }
}
