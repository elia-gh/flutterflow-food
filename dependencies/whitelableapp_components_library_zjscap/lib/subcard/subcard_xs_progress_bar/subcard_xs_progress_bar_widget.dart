import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/progress_bar/slider_progress_bar_with_label/slider_progress_bar_with_label_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'subcard_xs_progress_bar_model.dart';
export 'subcard_xs_progress_bar_model.dart';

class SubcardXsProgressBarWidget extends StatefulWidget {
  const SubcardXsProgressBarWidget({super.key});

  @override
  State<SubcardXsProgressBarWidget> createState() =>
      _SubcardXsProgressBarWidgetState();
}

class _SubcardXsProgressBarWidgetState
    extends State<SubcardXsProgressBarWidget> {
  late SubcardXsProgressBarModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SubcardXsProgressBarModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width * 1.0,
      height: MediaQuery.sizeOf(context).height * 0.4,
      decoration: BoxDecoration(
        color: Color(0x33FFFFFF),
        boxShadow: [
          BoxShadow(
            blurRadius: 4.0,
            color: Color(0x08000000),
            offset: Offset(
              0.0,
              2.0,
            ),
          )
        ],
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(12.0),
          bottomRight: Radius.circular(12.0),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Expanded(
              child: wrapWithModel(
                model: _model.sliderProgressBarWithLabelModel,
                updateCallback: () => safeSetState(() {}),
                child: SliderProgressBarWithLabelWidget(
                  initialValue: 0.0,
                  minValue: 0.0,
                  maxValue: 10.0,
                  activeColor: FlutterFlowTheme.of(context).buttonPrimary1,
                  leftLabel: 'It sucked',
                  leftLabelFontSize: 12.0,
                  leftLabelFontColor:
                      FlutterFlowTheme.of(context).secondaryText,
                  rightLabel: 'Awesome',
                  rightLabelFontSize: 12.0,
                  rightLabelFontColor:
                      FlutterFlowTheme.of(context).secondaryText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
