import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/list_items/sets/sets_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'subcard_xl_sets_model.dart';
export 'subcard_xl_sets_model.dart';

class SubcardXlSetsWidget extends StatefulWidget {
  const SubcardXlSetsWidget({
    super.key,
    required this.icon,
  });

  final Widget? icon;

  @override
  State<SubcardXlSetsWidget> createState() => _SubcardXlSetsWidgetState();
}

class _SubcardXlSetsWidgetState extends State<SubcardXlSetsWidget> {
  late SubcardXlSetsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SubcardXlSetsModel());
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
      height: MediaQuery.sizeOf(context).height * 0.6,
      decoration: BoxDecoration(
        color: Color(0xFFF4F8FC),
        boxShadow: [
          BoxShadow(
            blurRadius: 9.0,
            color: Color(0x33000000),
            offset: Offset(
              0.0,
              3.0,
            ),
          )
        ],
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(1.0, 0.0, 0.0, 0.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(10.0, 10.0, 10.0, 10.0),
              child: wrapWithModel(
                model: _model.setsModel1,
                updateCallback: () => safeSetState(() {}),
                child: SetsWidget(
                  labelText: 'Sets',
                ),
              ),
            ),
            Divider(
              thickness: 1.0,
              indent: 12.0,
              endIndent: 12.0,
              color: FlutterFlowTheme.of(context).alternate,
            ),
            Padding(
              padding: EdgeInsets.all(10.0),
              child: wrapWithModel(
                model: _model.setsModel2,
                updateCallback: () => safeSetState(() {}),
                child: SetsWidget(
                  labelText: 'Reps',
                ),
              ),
            ),
            Divider(
              thickness: 1.0,
              indent: 12.0,
              endIndent: 12.0,
              color: FlutterFlowTheme.of(context).alternate,
            ),
            Padding(
              padding: EdgeInsets.all(10.0),
              child: wrapWithModel(
                model: _model.setsModel3,
                updateCallback: () => safeSetState(() {}),
                child: SetsWidget(
                  labelText: 'Rest',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
