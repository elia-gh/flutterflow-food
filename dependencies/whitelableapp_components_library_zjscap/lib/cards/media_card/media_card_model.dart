import '/buttons/icon_button/icon_button_widget.dart';
import '/buttons/link_button_with_icon/primary_link_button_dynamic/primary_link_button_dynamic_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_video_player.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'media_card_widget.dart' show MediaCardWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MediaCardModel extends FlutterFlowModel<MediaCardWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for icon_button component.
  late IconButtonModel iconButtonModel;
  // Model for Primary_link_button_dynamic component.
  late PrimaryLinkButtonDynamicModel primaryLinkButtonDynamicModel;

  @override
  void initState(BuildContext context) {
    iconButtonModel = createModel(context, () => IconButtonModel());
    primaryLinkButtonDynamicModel =
        createModel(context, () => PrimaryLinkButtonDynamicModel());
  }

  @override
  void dispose() {
    iconButtonModel.dispose();
    primaryLinkButtonDynamicModel.dispose();
  }
}
