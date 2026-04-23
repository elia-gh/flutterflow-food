import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/tooltips/tooltip_legend_indicator/tooltip_legend_indicator_widget.dart';
import '/tooltips/tooltip_legend_item/tooltip_legend_item_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'tooltip_item_model.dart';
export 'tooltip_item_model.dart';

class TooltipItemWidget extends StatefulWidget {
  const TooltipItemWidget({
    super.key,
    this.listOfItems,
    bool? hasBg,
    this.tooltipColor1,
    this.tooltipColor2,
    this.tooltipColor3,
  }) : this.hasBg = hasBg ?? false;

  final dynamic listOfItems;
  final bool hasBg;
  final Color? tooltipColor1;
  final Color? tooltipColor2;
  final Color? tooltipColor3;

  @override
  State<TooltipItemWidget> createState() => _TooltipItemWidgetState();
}

class _TooltipItemWidgetState extends State<TooltipItemWidget> {
  late TooltipItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TooltipItemModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.0),
      child: Builder(
        builder: (context) {
          final items = widget!.listOfItems?.toList() ?? [];

          return Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(items.length, (itemsIndex) {
              final itemsItem = items[itemsIndex];
              return Container(
                decoration: BoxDecoration(),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(8.0, 4.0, 8.0, 4.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      TooltipLegendIndicatorWidget(
                        key: Key('Keyl5l_${itemsIndex}_of_${items.length}'),
                        type: getJsonField(
                          itemsItem,
                          r'''$.type''',
                        ).toString(),
                        tooltipColor1: valueOrDefault<Color>(
                          widget!.tooltipColor1,
                          Color(0xFF551F97),
                        ),
                        tooltipColor2: valueOrDefault<Color>(
                          widget!.tooltipColor2,
                          Color(0xFF8353BE),
                        ),
                        tooltipColor3: valueOrDefault<Color>(
                          widget!.tooltipColor3,
                          Color(0xFFD7C9E9),
                        ),
                      ),
                      TooltipLegendItemWidget(
                        key: Key('Keyay1_${itemsIndex}_of_${items.length}'),
                        percentage: getJsonField(
                          itemsItem,
                          r'''$.percentage''',
                        ).toString(),
                        type: getJsonField(
                          itemsItem,
                          r'''$.type''',
                        ).toString(),
                      ),
                    ].divide(SizedBox(width: 12.0)),
                  ),
                ),
              );
            }).divide(SizedBox(width: 12.0)),
          );
        },
      ),
    );
  }
}
