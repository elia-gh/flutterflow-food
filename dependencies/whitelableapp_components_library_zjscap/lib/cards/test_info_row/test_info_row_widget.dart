import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'test_info_row_model.dart';
export 'test_info_row_model.dart';

class TestInfoRowWidget extends StatefulWidget {
  const TestInfoRowWidget({
    super.key,
    this.dateIcon,
    this.date,
    this.dateColor,
    this.dateFontSize,
    this.retakeMonth,
    this.label,
    this.dateReminderIcon,
  });

  final Widget? dateIcon;
  final String? date;
  final Color? dateColor;
  final double? dateFontSize;
  final int? retakeMonth;
  final String? label;
  final Widget? dateReminderIcon;

  @override
  State<TestInfoRowWidget> createState() => _TestInfoRowWidgetState();
}

class _TestInfoRowWidgetState extends State<TestInfoRowWidget> {
  late TestInfoRowModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TestInfoRowModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 0.0,
      runSpacing: 0.0,
      alignment: WrapAlignment.start,
      crossAxisAlignment: WrapCrossAlignment.start,
      direction: Axis.horizontal,
      runAlignment: WrapAlignment.start,
      verticalDirection: VerticalDirection.down,
      clipBehavior: Clip.none,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(6.0, 6.0, 0.0, 0.0),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              widget!.dateIcon!,
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Text(
                    valueOrDefault<String>(
                      widget!.label,
                      'Next test',
                    ),
                    style: FlutterFlowTheme.of(context).labelMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          letterSpacing: 0.0,
                          lineHeight: 1.4,
                        ),
                  ),
                  Text(
                    valueOrDefault<String>(
                      widget!.date,
                      'Aug, 1st',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          color: valueOrDefault<Color>(
                            widget!.dateColor,
                            FlutterFlowTheme.of(context).secondaryText,
                          ),
                          fontSize: valueOrDefault<double>(
                            widget!.dateFontSize,
                            14.0,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                          lineHeight: 1.4,
                        ),
                  ),
                ].divide(SizedBox(width: 4.0)),
              ),
              SizedBox(
                height: 9.0,
                child: VerticalDivider(
                  width: 1.0,
                  thickness: 1.0,
                  indent: 2.0,
                  color: FlutterFlowTheme.of(context).secondaryText,
                ),
              ),
              widget!.dateReminderIcon!,
              Text(
                'Ratake every ${valueOrDefault<String>(
                  widget!.retakeMonth?.toString(),
                  '3',
                )} months',
                style: FlutterFlowTheme.of(context).labelMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      letterSpacing: 0.0,
                      lineHeight: 1.4,
                    ),
              ),
            ].divide(SizedBox(width: 8.0)),
          ),
        ),
      ],
    );
  }
}
