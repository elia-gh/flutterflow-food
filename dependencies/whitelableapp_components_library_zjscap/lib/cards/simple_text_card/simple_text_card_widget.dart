import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'simple_text_card_model.dart';
export 'simple_text_card_model.dart';

class SimpleTextCardWidget extends StatefulWidget {
  const SimpleTextCardWidget({
    super.key,
    this.text,
    this.textSize,
    this.textColor,
  });

  final String? text;
  final double? textSize;
  final Color? textColor;

  @override
  State<SimpleTextCardWidget> createState() => _SimpleTextCardWidgetState();
}

class _SimpleTextCardWidgetState extends State<SimpleTextCardWidget> {
  late SimpleTextCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SimpleTextCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: 11.9,
            color: Color(0x0E000000),
            offset: Offset(
              0.0,
              4.0,
            ),
            spreadRadius: 0.0,
          )
        ],
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).bGCardPrimary1,
            FlutterFlowTheme.of(context).bGCardPrimary2
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(15.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokeSecondary,
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Text(
          valueOrDefault<String>(
            widget!.text,
            '--',
          ),
          style: FlutterFlowTheme.of(context).bodyMedium.override(
                fontFamily: 'SF Pro Display',
                package: 'whitelableapp_components_library_zjscap',
                color: widget!.textColor,
                fontSize: widget!.textSize,
                letterSpacing: 0.0,
                fontWeight: FontWeight.normal,
              ),
        ),
      ),
    );
  }
}
