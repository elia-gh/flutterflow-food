import '/cards/food_overview_single_card_dynamic_icon/food_overview_single_card_dynamic_icon_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/image_and_video_content/image_square/image_square_widget.dart';
import '/image_and_video_content/profile_icon/profile_icon_widget.dart';
import '/inputs/dropdown_with_border/dropdown_with_border_widget.dart';
import '/inputs/text_field_with_label/text_field_with_label_widget.dart';
import '/list_items/cycle_tab/cycle_tab_widget.dart';
import 'dart:ui';
import 'image_and_video_test_widget.dart' show ImageAndVideoTestWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ImageAndVideoTestModel extends FlutterFlowModel<ImageAndVideoTestWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for image_square component.
  late ImageSquareModel imageSquareModel1;
  // Model for image_square component.
  late ImageSquareModel imageSquareModel2;
  // Model for image_square component.
  late ImageSquareModel imageSquareModel3;
  // Model for profile_icon component.
  late ProfileIconModel profileIconModel1;
  // Model for profile_icon component.
  late ProfileIconModel profileIconModel2;
  // Model for profile_icon component.
  late ProfileIconModel profileIconModel3;
  // Model for food_overview_single_card_dynamic_icon component.
  late FoodOverviewSingleCardDynamicIconModel
      foodOverviewSingleCardDynamicIconModel;
  // Model for text_field_with_label component.
  late TextFieldWithLabelModel textFieldWithLabelModel;
  // Model for dropdown_with_border component.
  late DropdownWithBorderModel dropdownWithBorderModel;

  @override
  void initState(BuildContext context) {
    imageSquareModel1 = createModel(context, () => ImageSquareModel());
    imageSquareModel2 = createModel(context, () => ImageSquareModel());
    imageSquareModel3 = createModel(context, () => ImageSquareModel());
    profileIconModel1 = createModel(context, () => ProfileIconModel());
    profileIconModel2 = createModel(context, () => ProfileIconModel());
    profileIconModel3 = createModel(context, () => ProfileIconModel());
    foodOverviewSingleCardDynamicIconModel =
        createModel(context, () => FoodOverviewSingleCardDynamicIconModel());
    textFieldWithLabelModel =
        createModel(context, () => TextFieldWithLabelModel());
    dropdownWithBorderModel =
        createModel(context, () => DropdownWithBorderModel());
  }

  @override
  void dispose() {
    imageSquareModel1.dispose();
    imageSquareModel2.dispose();
    imageSquareModel3.dispose();
    profileIconModel1.dispose();
    profileIconModel2.dispose();
    profileIconModel3.dispose();
    foodOverviewSingleCardDynamicIconModel.dispose();
    textFieldWithLabelModel.dispose();
    dropdownWithBorderModel.dispose();
  }
}
