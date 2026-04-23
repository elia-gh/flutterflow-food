import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'cycle_tab_model.dart';
export 'cycle_tab_model.dart';

class CycleTabWidget extends StatefulWidget {
  const CycleTabWidget({
    super.key,
    this.text,
    this.textSize,
    this.textColor,
    this.subtext,
    this.subtextSize,
    this.subtextColor,
    this.icon,
    this.cycleCircleSize,
    this.dailyCycle,
    this.onTap,
    this.color,
  });

  final String? text;
  final double? textSize;
  final Color? textColor;
  final String? subtext;
  final double? subtextSize;
  final Color? subtextColor;
  final Widget? icon;
  final double? cycleCircleSize;
  final dynamic dailyCycle;
  final Future Function()? onTap;
  final Color? color;

  @override
  State<CycleTabWidget> createState() => _CycleTabWidgetState();
}

class _CycleTabWidgetState extends State<CycleTabWidget> {
  late CycleTabModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CycleTabModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                valueOrDefault<String>(
                  widget!.text,
                  'Days',
                ),
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: widget!.textColor,
                      fontSize: widget!.textSize,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.normal,
                    ),
              ),
              Text(
                valueOrDefault<String>(
                  widget!.subtext,
                  'subtext',
                ),
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: valueOrDefault<Color>(
                        widget!.subtextColor,
                        FlutterFlowTheme.of(context).textSecondary,
                      ),
                      fontSize: widget!.subtextSize,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.normal,
                    ),
              ),
              Flexible(
                child: Builder(
                  builder: (context) {
                    final cycle = widget!.dailyCycle?.toList() ?? [];

                    return Wrap(
                      spacing: 1.91,
                      runSpacing: 4.0,
                      alignment: WrapAlignment.start,
                      crossAxisAlignment: WrapCrossAlignment.start,
                      direction: Axis.horizontal,
                      runAlignment: WrapAlignment.start,
                      verticalDirection: VerticalDirection.down,
                      clipBehavior: Clip.none,
                      children: List.generate(cycle.length, (cycleIndex) {
                        final cycleItem = cycle[cycleIndex];
                        return Container(
                          width: valueOrDefault<double>(
                            widget!.cycleCircleSize,
                            7.2,
                          ),
                          height: valueOrDefault<double>(
                            widget!.cycleCircleSize,
                            7.2,
                          ),
                          decoration: BoxDecoration(
                            color: () {
                              if ('period' == cycleItem.toString()) {
                                return Color(0xFFDE1135);
                              } else if ('light period' ==
                                  cycleItem.toString()) {
                                return Color(0xFFFFB2AB);
                              } else if ('ovulation' == cycleItem.toString()) {
                                return Color(0xFF6C85A4);
                              } else if ('fertile window' ==
                                  cycleItem.toString()) {
                                return Color(0xFFAFC7D9);
                              } else {
                                return FlutterFlowTheme.of(context)
                                    .buttonSecondaryDefault;
                              }
                            }(),
                            shape: BoxShape.circle,
                          ),
                        );
                      }),
                    );
                  },
                ),
              ),
            ].divide(SizedBox(height: 12.0)),
          ),
        ),
        InkWell(
          splashColor: Colors.transparent,
          focusColor: Colors.transparent,
          hoverColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () async {
            await widget.onTap?.call();
          },
          child: widget!.icon!,
        ),
      ].divide(SizedBox(width: 16.0)),
    );
  }
}
