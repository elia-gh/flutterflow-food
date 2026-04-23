import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/list_items/reps/reps_widget.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'subcard_xl_reps_model.dart';
export 'subcard_xl_reps_model.dart';

class SubcardXlRepsWidget extends StatefulWidget {
  const SubcardXlRepsWidget({
    super.key,
    required this.noOfSets,
    required this.timer,
    required this.iconAction,
  });

  final int? noOfSets;
  final String? timer;
  final Future Function()? iconAction;

  @override
  State<SubcardXlRepsWidget> createState() => _SubcardXlRepsWidgetState();
}

class _SubcardXlRepsWidgetState extends State<SubcardXlRepsWidget> {
  late SubcardXlRepsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SubcardXlRepsModel());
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
      width: MediaQuery.sizeOf(context).width * 1.0,
      height: 200.0,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: 11.9,
            color: Color(0x08000000),
            offset: Offset(
              0.0,
              4.0,
            ),
          )
        ],
        gradient: LinearGradient(
          colors: [Color(0xFFA4B6C2), Color(0xFFFFFFFC)],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(0.0, -1.0),
          end: AlignmentDirectional(0, 1.0),
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(12.0),
          bottomRight: Radius.circular(12.0),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: MediaQuery.sizeOf(context).width * 1.0,
              height: 100.0,
              decoration: BoxDecoration(),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(1.0, 0.0, 0.0, 0.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    wrapWithModel(
                      model: _model.repsModel,
                      updateCallback: () => safeSetState(() {}),
                      child: RepsWidget(
                        noOfSets: widget!.noOfSets,
                        time: widget!.timer,
                        icon: Icon(
                          Icons.settings_outlined,
                          color: FlutterFlowTheme.of(context).iconSecondary,
                          size: 16.0,
                        ),
                        iconAction: () async {
                          await widget.iconAction?.call();
                        },
                      ),
                    ),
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
                  ],
                ),
              ),
            ),
          ].divide(SizedBox(height: 1.0)),
        ),
      ),
    );
  }
}
