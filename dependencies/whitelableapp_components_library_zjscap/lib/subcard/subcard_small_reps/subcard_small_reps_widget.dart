import '/buttons/button/primary_button/primary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'subcard_small_reps_model.dart';
export 'subcard_small_reps_model.dart';

class SubcardSmallRepsWidget extends StatefulWidget {
  const SubcardSmallRepsWidget({
    super.key,
    required this.buttonAction,
  });

  final Future Function()? buttonAction;

  @override
  State<SubcardSmallRepsWidget> createState() => _SubcardSmallRepsWidgetState();
}

class _SubcardSmallRepsWidgetState extends State<SubcardSmallRepsWidget> {
  late SubcardSmallRepsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SubcardSmallRepsModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Container(
      width: MediaQuery.sizeOf(context).width * 3.43,
      height: 120.0,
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
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Container(
            width: double.infinity,
            height: 45.0,
            child: custom_widgets.RepsSelectionWidgetForList(
              width: double.infinity,
              height: 45.0,
              repsList: FFAppState().repsList,
              weightsList: FFAppState().weightsList,
            ),
          ),
          InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () async {
              await widget.buttonAction?.call();
            },
            child: wrapWithModel(
              model: _model.primaryButtonModel,
              updateCallback: () => safeSetState(() {}),
              child: PrimaryButtonWidget(
                buttonWidth: MediaQuery.sizeOf(context).width * 0.85,
                buttonHeight: 40.0,
                buttonName: 'Submit',
                isDisabled: false,
                buttonFontSize: 16.0,
                onTap: () async {
                  await widget.buttonAction?.call();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
