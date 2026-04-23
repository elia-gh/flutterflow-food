import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/tooltips/horizontal_tooltip_legend_indicator/horizontal_tooltip_legend_indicator_widget.dart';
import 'dart:ui';
import 'horizontal_tooltip_legend_item_widget.dart'
    show HorizontalTooltipLegendItemWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HorizontalTooltipLegendItemModel
    extends FlutterFlowModel<HorizontalTooltipLegendItemWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for horizontal_tooltip_legend_indicator component.
  late HorizontalTooltipLegendIndicatorModel
      horizontalTooltipLegendIndicatorModel;

  @override
  void initState(BuildContext context) {
    horizontalTooltipLegendIndicatorModel =
        createModel(context, () => HorizontalTooltipLegendIndicatorModel());
  }

  @override
  void dispose() {
    horizontalTooltipLegendIndicatorModel.dispose();
  }
}
