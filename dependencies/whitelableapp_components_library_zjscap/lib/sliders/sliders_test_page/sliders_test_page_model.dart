import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/sliders/emoji_slider/emoji_slider_widget.dart';
import '/sliders/emoji_slider_v2/emoji_slider_v2_widget.dart';
import '/sliders/emoji_slider_v3/emoji_slider_v3_widget.dart';
import '/sliders/ruler_slider/ruler_slider_widget.dart';
import '/sliders/slider/slider_widget.dart';
import '/sliders/slider_v2/slider_v2_widget.dart';
import '/sliders/time_slider/time_slider_widget.dart';
import 'dart:ui';
import 'sliders_test_page_widget.dart' show SlidersTestPageWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SlidersTestPageModel extends FlutterFlowModel<SlidersTestPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for slider component.
  late SliderModel sliderModel;
  // Model for emoji_slider component.
  late EmojiSliderModel emojiSliderModel;
  // Model for emoji_slider_v2 component.
  late EmojiSliderV2Model emojiSliderV2Model;
  // Model for emoji_slider_v3 component.
  late EmojiSliderV3Model emojiSliderV3Model;
  // Model for time_slider component.
  late TimeSliderModel timeSliderModel;
  // Model for ruler_slider component.
  late RulerSliderModel rulerSliderModel;
  // Model for slider_v2 component.
  late SliderV2Model sliderV2Model;

  @override
  void initState(BuildContext context) {
    sliderModel = createModel(context, () => SliderModel());
    emojiSliderModel = createModel(context, () => EmojiSliderModel());
    emojiSliderV2Model = createModel(context, () => EmojiSliderV2Model());
    emojiSliderV3Model = createModel(context, () => EmojiSliderV3Model());
    timeSliderModel = createModel(context, () => TimeSliderModel());
    rulerSliderModel = createModel(context, () => RulerSliderModel());
    sliderV2Model = createModel(context, () => SliderV2Model());
  }

  @override
  void dispose() {
    sliderModel.dispose();
    emojiSliderModel.dispose();
    emojiSliderV2Model.dispose();
    emojiSliderV3Model.dispose();
    timeSliderModel.dispose();
    rulerSliderModel.dispose();
    sliderV2Model.dispose();
  }
}
