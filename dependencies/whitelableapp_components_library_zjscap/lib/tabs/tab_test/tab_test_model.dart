import '/badges/badge_progress_bar/badge_progress_bar_widget.dart';
import '/badges/badge_progress_bar_small/badge_progress_bar_small_widget.dart';
import '/badges/circle_badge_percentage/circle_badge_percentage_widget.dart';
import '/badges/simple_badge/simple_badge_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/tabs/tab/tab_widget.dart';
import '/tabs/tab_dropdown/tab_dropdown_widget.dart';
import '/tabs/tab_icons/tab_icons_widget.dart';
import '/tabs/tab_item/tab_item_widget.dart';
import '/tooltips/tooltip_item/tooltip_item_widget.dart';
import 'dart:ui';
import 'package:aligned_tooltip/aligned_tooltip.dart';
import 'tab_test_widget.dart' show TabTestWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TabTestModel extends FlutterFlowModel<TabTestWidget> {
  ///  Local state fields for this page.

  List<String> tabs = [
    'Tab active',
    'Tab default 1 ',
    'Tab default 2',
    'Tab default 3',
    'Tab default 4'
  ];
  void addToTabs(String item) => tabs.add(item);
  void removeFromTabs(String item) => tabs.remove(item);
  void removeAtIndexFromTabs(int index) => tabs.removeAt(index);
  void insertAtIndexInTabs(int index, String item) => tabs.insert(index, item);
  void updateTabsAtIndex(int index, Function(String) updateFn) =>
      tabs[index] = updateFn(tabs[index]);

  String? selectedTab = '';

  ///  State fields for stateful widgets in this page.

  // Model for tab component.
  late TabModel tabModel;
  // Model for simple_badge component.
  late SimpleBadgeModel simpleBadgeModel;
  // Model for badge_progress_bar_small component.
  late BadgeProgressBarSmallModel badgeProgressBarSmallModel1;
  // Model for badge_progress_bar_small component.
  late BadgeProgressBarSmallModel badgeProgressBarSmallModel2;
  // Model for badge_progress_bar_small component.
  late BadgeProgressBarSmallModel badgeProgressBarSmallModel3;
  // Model for badge_progress_bar component.
  late BadgeProgressBarModel badgeProgressBarModel1;
  // Model for badge_progress_bar component.
  late BadgeProgressBarModel badgeProgressBarModel2;
  // Model for badge_progress_bar component.
  late BadgeProgressBarModel badgeProgressBarModel3;
  // Model for tab_dropdown component.
  late TabDropdownModel tabDropdownModel;
  // Model for circle_badge_percentage component.
  late CircleBadgePercentageModel circleBadgePercentageModel1;
  // Model for circle_badge_percentage component.
  late CircleBadgePercentageModel circleBadgePercentageModel2;
  // Model for circle_badge_percentage component.
  late CircleBadgePercentageModel circleBadgePercentageModel3;
  // Model for tab_icons component.
  late TabIconsModel tabIconsModel1;
  // Model for tab_icons component.
  late TabIconsModel tabIconsModel2;

  @override
  void initState(BuildContext context) {
    tabModel = createModel(context, () => TabModel());
    simpleBadgeModel = createModel(context, () => SimpleBadgeModel());
    badgeProgressBarSmallModel1 =
        createModel(context, () => BadgeProgressBarSmallModel());
    badgeProgressBarSmallModel2 =
        createModel(context, () => BadgeProgressBarSmallModel());
    badgeProgressBarSmallModel3 =
        createModel(context, () => BadgeProgressBarSmallModel());
    badgeProgressBarModel1 =
        createModel(context, () => BadgeProgressBarModel());
    badgeProgressBarModel2 =
        createModel(context, () => BadgeProgressBarModel());
    badgeProgressBarModel3 =
        createModel(context, () => BadgeProgressBarModel());
    tabDropdownModel = createModel(context, () => TabDropdownModel());
    circleBadgePercentageModel1 =
        createModel(context, () => CircleBadgePercentageModel());
    circleBadgePercentageModel2 =
        createModel(context, () => CircleBadgePercentageModel());
    circleBadgePercentageModel3 =
        createModel(context, () => CircleBadgePercentageModel());
    tabIconsModel1 = createModel(context, () => TabIconsModel());
    tabIconsModel2 = createModel(context, () => TabIconsModel());
  }

  @override
  void dispose() {
    tabModel.dispose();
    simpleBadgeModel.dispose();
    badgeProgressBarSmallModel1.dispose();
    badgeProgressBarSmallModel2.dispose();
    badgeProgressBarSmallModel3.dispose();
    badgeProgressBarModel1.dispose();
    badgeProgressBarModel2.dispose();
    badgeProgressBarModel3.dispose();
    tabDropdownModel.dispose();
    circleBadgePercentageModel1.dispose();
    circleBadgePercentageModel2.dispose();
    circleBadgePercentageModel3.dispose();
    tabIconsModel1.dispose();
    tabIconsModel2.dispose();
  }
}
