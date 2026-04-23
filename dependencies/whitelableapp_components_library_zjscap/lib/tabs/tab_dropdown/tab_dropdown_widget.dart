import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'tab_dropdown_model.dart';
export 'tab_dropdown_model.dart';

class TabDropdownWidget extends StatefulWidget {
  const TabDropdownWidget({
    super.key,
    this.tabList,
    required this.bgColor,
    required this.textColor,
    required this.icon,
  });

  final List<String>? tabList;
  final Color? bgColor;
  final Color? textColor;
  final Widget? icon;

  @override
  State<TabDropdownWidget> createState() => _TabDropdownWidgetState();
}

class _TabDropdownWidgetState extends State<TabDropdownWidget> {
  late TabDropdownModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TabDropdownModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.selectedTab = widget!.tabList?.firstOrNull;
      safeSetState(() {});
    });
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        final tabNames = widget!.tabList?.toList() ?? [];

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: List.generate(tabNames.length, (tabNamesIndex) {
              final tabNamesItem = tabNames[tabNamesIndex];
              return Padding(
                padding: EdgeInsets.all(4.0),
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    _model.selectedTab = tabNamesItem;
                    safeSetState(() {});
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: valueOrDefault<Color>(
                        _model.selectedTab == tabNamesItem
                            ? widget!.bgColor
                            : Colors.transparent,
                        FlutterFlowTheme.of(context).secondaryBackground,
                      ),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 2.0,
                          color: _model.selectedTab == tabNamesItem
                              ? Color(0xB26C85A4)
                              : Colors.transparent,
                          offset: Offset(
                            2.0,
                            2.0,
                          ),
                        )
                      ],
                      borderRadius: BorderRadius.circular(100.0),
                    ),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 8.0, 16.0, 8.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Opacity(
                            opacity: 0.6,
                            child: Text(
                              tabNamesItem,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: widget!.textColor,
                                    letterSpacing: 0.0,
                                  ),
                            ),
                          ),
                          widget!.icon!,
                        ].divide(SizedBox(width: 8.0)),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }
}
