import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'subcard_med_plan_list_model.dart';
export 'subcard_med_plan_list_model.dart';

class SubcardMedPlanListWidget extends StatefulWidget {
  const SubcardMedPlanListWidget({
    super.key,
    required this.labelName,
  });

  final String? labelName;

  @override
  State<SubcardMedPlanListWidget> createState() =>
      _SubcardMedPlanListWidgetState();
}

class _SubcardMedPlanListWidgetState extends State<SubcardMedPlanListWidget> {
  late SubcardMedPlanListModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SubcardMedPlanListModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          width: 343.0,
          height: 42.0,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).strokeSecondary,
          ),
          child: Material(
            color: Colors.transparent,
            child: ListTile(
              title: Text(
                widget!.labelName!,
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      letterSpacing: 0.0,
                    ),
              ),
              trailing: Icon(
                Icons.arrow_forward_ios_rounded,
                color: FlutterFlowTheme.of(context).iconSecondary,
                size: 16.0,
              ),
              tileColor: FlutterFlowTheme.of(context).strokeSecondary,
              dense: false,
              contentPadding:
                  EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
