import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'mindfulness_tab_model.dart';
export 'mindfulness_tab_model.dart';

class MindfulnessTabWidget extends StatefulWidget {
  const MindfulnessTabWidget({
    super.key,
    this.tabList,
    required this.bgColor,
    required this.textColor,
    this.onTap,
    this.initialSelectedTab,
  });

  final List<String>? tabList;
  final Color? bgColor;
  final Color? textColor;
  final Future Function()? onTap;
  final String? initialSelectedTab;

  @override
  State<MindfulnessTabWidget> createState() => _MindfulnessTabWidgetState();
}

class _MindfulnessTabWidgetState extends State<MindfulnessTabWidget> {
  late MindfulnessTabModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MindfulnessTabModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (widget!.initialSelectedTab != null &&
          widget!.initialSelectedTab != '') {
        _model.selectedTab = widget!.initialSelectedTab;
        safeSetState(() {});
      } else {
        _model.selectedTab = widget!.tabList?.firstOrNull;
        safeSetState(() {});
      }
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
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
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
                    await widget.onTap?.call();
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          valueOrDefault<Color>(
                            _model.selectedTab == tabNamesItem
                                ? FlutterFlowTheme.of(context).bGCardPrimary1
                                : Colors.transparent,
                            FlutterFlowTheme.of(context).bGCardPrimary1,
                          ),
                          valueOrDefault<Color>(
                            _model.selectedTab == tabNamesItem
                                ? FlutterFlowTheme.of(context).bGCardPrimary2
                                : Colors.transparent,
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
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 8.0, 16.0, 8.0),
                        child: Text(
                          tabNamesItem,
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: valueOrDefault<Color>(
                                      widget!.textColor,
                                      FlutterFlowTheme.of(context).textPrimary,
                                    ),
                                    letterSpacing: 0.0,
                                  ),
                        ),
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
