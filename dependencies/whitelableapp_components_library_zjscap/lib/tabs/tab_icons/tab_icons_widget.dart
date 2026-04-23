import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'tab_icons_model.dart';
export 'tab_icons_model.dart';

class TabIconsWidget extends StatefulWidget {
  const TabIconsWidget({
    super.key,
    required this.icon,
    required this.bgColor,
    required this.iconValue,
    required this.selectedTab,
  });

  final Widget? icon;
  final Color? bgColor;
  final String? iconValue;
  final Future Function()? selectedTab;

  @override
  State<TabIconsWidget> createState() => _TabIconsWidgetState();
}

class _TabIconsWidgetState extends State<TabIconsWidget> {
  late TabIconsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TabIconsModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () async {
              if (_model.activeTab) {
                if (_model.selectedTab == widget!.iconValue) {
                  _model.activeTab = false;
                  _model.selectedTab = null;
                  safeSetState(() {});
                } else {
                  _model.activeTab = false;
                  safeSetState(() {});
                  _model.activeTab = true;
                  _model.selectedTab = widget!.iconValue;
                  safeSetState(() {});
                }
              } else {
                _model.activeTab = true;
                _model.selectedTab = widget!.iconValue;
                safeSetState(() {});
              }

              await widget.selectedTab?.call();
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100.0),
                border: Border.all(
                  color: FlutterFlowTheme.of(context).grey200,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(4.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                    borderRadius: BorderRadius.circular(100.0),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(valueOrDefault<double>(
                      (widget!.iconValue == _model.selectedTab) &&
                              _model.activeTab
                          ? 12.0
                          : 8.0,
                      0.0,
                    )),
                    child: widget!.icon!,
                  ),
                ),
              ),
            ),
          ),
        ].divide(SizedBox(width: 8.0)),
      ),
    );
  }
}
