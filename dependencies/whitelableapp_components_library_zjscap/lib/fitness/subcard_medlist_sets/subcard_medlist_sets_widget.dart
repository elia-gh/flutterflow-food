import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'subcard_medlist_sets_model.dart';
export 'subcard_medlist_sets_model.dart';

class SubcardMedlistSetsWidget extends StatefulWidget {
  const SubcardMedlistSetsWidget({
    super.key,
    this.setnumber,
    this.repsList,
    this.weightList,
  });

  final String? setnumber;
  final List<String>? repsList;
  final List<String>? weightList;

  @override
  State<SubcardMedlistSetsWidget> createState() =>
      _SubcardMedlistSetsWidgetState();
}

class _SubcardMedlistSetsWidgetState extends State<SubcardMedlistSetsWidget> {
  late SubcardMedlistSetsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SubcardMedlistSetsModel());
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
      decoration: BoxDecoration(),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Theme(
                  data: ThemeData(
                    checkboxTheme: CheckboxThemeData(
                      visualDensity: VisualDensity.compact,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4.0),
                      ),
                    ),
                    unselectedWidgetColor:
                        FlutterFlowTheme.of(context).alternate,
                  ),
                  child: Checkbox(
                    value: _model.checkboxValue ??= true,
                    onChanged: (newValue) async {
                      safeSetState(() => _model.checkboxValue = newValue!);
                    },
                    side: (FlutterFlowTheme.of(context).alternate != null)
                        ? BorderSide(
                            width: 2,
                            color: FlutterFlowTheme.of(context).alternate!,
                          )
                        : null,
                    activeColor: FlutterFlowTheme.of(context).colorsBlue,
                    checkColor: FlutterFlowTheme.of(context).info,
                  ),
                ),
                Expanded(
                  child: Text(
                    valueOrDefault<String>(
                      widget!.setnumber,
                      'SET 1',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: FlutterFlowTheme.of(context).textSecondary,
                          letterSpacing: 0.0,
                        ),
                  ),
                ),
                Icon(
                  Icons.settings_outlined,
                  color: FlutterFlowTheme.of(context).iconSecondary,
                  size: 16.0,
                ),
              ],
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 16.0),
              child: Container(
                width: double.infinity,
                height: 45.0,
                child: custom_widgets.RepsSelectionWidgetForList(
                  width: double.infinity,
                  height: 45.0,
                  repsList: widget!.repsList,
                  weightsList: widget!.weightList,
                ),
              ),
            ),
            Divider(
              height: 1.0,
              thickness: 1.0,
              color: FlutterFlowTheme.of(context).strokeSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
