import '/badges/dot_badge_dynamic_color/dot_badge_dynamic_color_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'list_item_checkbox_icon_tile_widget.dart'
    show ListItemCheckboxIconTileWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ListItemCheckboxIconTileModel
    extends FlutterFlowModel<ListItemCheckboxIconTileWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // Model for dot_badge_dynamic_color component.
  late DotBadgeDynamicColorModel dotBadgeDynamicColorModel;

  @override
  void initState(BuildContext context) {
    dotBadgeDynamicColorModel =
        createModel(context, () => DotBadgeDynamicColorModel());
  }

  @override
  void dispose() {
    dotBadgeDynamicColorModel.dispose();
  }
}
