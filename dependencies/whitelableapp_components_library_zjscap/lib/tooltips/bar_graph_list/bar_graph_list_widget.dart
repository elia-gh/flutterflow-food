import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/tooltips/horizontal_tooltip_legend_item/horizontal_tooltip_legend_item_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'bar_graph_list_model.dart';
export 'bar_graph_list_model.dart';

class BarGraphListWidget extends StatefulWidget {
  const BarGraphListWidget({
    super.key,
    this.listOfItems,
  });

  final dynamic listOfItems;

  @override
  State<BarGraphListWidget> createState() => _BarGraphListWidgetState();
}

class _BarGraphListWidgetState extends State<BarGraphListWidget> {
  late BarGraphListModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BarGraphListModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Builder(
          builder: (context) {
            final items = widget!.listOfItems?.toList() ?? [];

            return Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: List.generate(items.length, (itemsIndex) {
                final itemsItem = items[itemsIndex];
                return Expanded(
                  child: HorizontalTooltipLegendItemWidget(
                    key: Key('Keyx62_${itemsIndex}_of_${items.length}'),
                  ),
                );
              }).divide(SizedBox(height: 15.0)),
            );
          },
        ),
      ],
    );
  }
}
