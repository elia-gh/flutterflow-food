import '/components/macro_stats_card/macro_stats_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'food_diary_save_as_meal_component_widget.dart'
    show FoodDiarySaveAsMealComponentWidget;
import 'package:whitelableapp_components_library_zjscap/buttons/icon_button/icon_button_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/buttons/link_button_with_icon/primary_link_button_dynamic/primary_link_button_dynamic_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:whitelableapp_components_library_zjscap/inputs/text_field_with_label_default/text_field_with_label_default_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/subcard/subcard_food_macros_no_bg/subcard_food_macros_no_bg_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:flutter/material.dart';

class FoodDiarySaveAsMealComponentModel
    extends FlutterFlowModel<FoodDiarySaveAsMealComponentWidget> {
  ///  Local state fields for this component.

  String? selectedTab;

  bool? isPhotoupload = false;

  ///  State fields for stateful widgets in this component.

  // Model for text_field_with_label_default component.
  late whitelableapp_components_library_zjscap.TextFieldWithLabelDefaultModel
      textFieldWithLabelDefaultModel;
  bool isDataUploading_uploadDataGe6 = false;
  FFUploadedFile uploadedLocalFile_uploadDataGe6 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Model for icon_button component.
  late whitelableapp_components_library_zjscap.IconButtonModel iconButtonModel;
  // Model for subcard_food_macros_no_bg component.
  late whitelableapp_components_library_zjscap.SubcardFoodMacrosNoBgModel
      subcardFoodMacrosNoBgModel;
  // Model for MacroStatsCard component.
  late MacroStatsCardModel macroStatsCardModel;
  // Model for Primary_link_button_dynamic component.
  late whitelableapp_components_library_zjscap.PrimaryLinkButtonDynamicModel
      primaryLinkButtonDynamicModel;

  @override
  void initState(BuildContext context) {
    textFieldWithLabelDefaultModel =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .TextFieldWithLabelDefaultModel());
    iconButtonModel = whitelableapp_components_library_zjscap_util.createModel(
        context,
        () => whitelableapp_components_library_zjscap.IconButtonModel());
    subcardFoodMacrosNoBgModel =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .SubcardFoodMacrosNoBgModel());
    macroStatsCardModel = createModel(context, () => MacroStatsCardModel());
    primaryLinkButtonDynamicModel =
        whitelableapp_components_library_zjscap_util.createModel(
            context,
            () => whitelableapp_components_library_zjscap
                .PrimaryLinkButtonDynamicModel());
  }

  @override
  void dispose() {
    textFieldWithLabelDefaultModel.dispose();
    iconButtonModel.dispose();
    subcardFoodMacrosNoBgModel.dispose();
    macroStatsCardModel.dispose();
    primaryLinkButtonDynamicModel.dispose();
  }
}
