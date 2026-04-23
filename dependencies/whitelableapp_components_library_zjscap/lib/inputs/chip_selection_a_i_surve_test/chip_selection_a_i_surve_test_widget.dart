import '/buttons/button/primary_button/primary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'chip_selection_a_i_surve_test_model.dart';
export 'chip_selection_a_i_surve_test_model.dart';

class ChipSelectionAISurveTestWidget extends StatefulWidget {
  const ChipSelectionAISurveTestWidget({
    super.key,
    this.bgGradientColor1,
    this.bgGradientColor2,
    this.chipName1,
    this.chipName2,
    this.chipName3,
    this.chipName4,
    this.chipName5,
    this.chipNames,
  });

  final Color? bgGradientColor1;
  final Color? bgGradientColor2;
  final String? chipName1;
  final String? chipName2;
  final String? chipName3;
  final String? chipName4;
  final String? chipName5;
  final List<String>? chipNames;

  @override
  State<ChipSelectionAISurveTestWidget> createState() =>
      _ChipSelectionAISurveTestWidgetState();
}

class _ChipSelectionAISurveTestWidgetState
    extends State<ChipSelectionAISurveTestWidget> {
  late ChipSelectionAISurveTestModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChipSelectionAISurveTestModel());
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
        gradient: LinearGradient(
          colors: [
            valueOrDefault<Color>(
              widget!.bgGradientColor1,
              FlutterFlowTheme.of(context).bGCardPrimary1,
            ),
            valueOrDefault<Color>(
              widget!.bgGradientColor2,
              FlutterFlowTheme.of(context).bGCardPrimary2,
            )
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokeSecondary,
          width: 1.0,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(12.0),
            child: Builder(
              builder: (context) {
                final chipNamesRow = widget!.chipNames?.toList() ?? [];

                return Wrap(
                  spacing: 8.0,
                  runSpacing: 8.0,
                  alignment: WrapAlignment.start,
                  crossAxisAlignment: WrapCrossAlignment.start,
                  direction: Axis.horizontal,
                  runAlignment: WrapAlignment.start,
                  verticalDirection: VerticalDirection.down,
                  clipBehavior: Clip.none,
                  children:
                      List.generate(chipNamesRow.length, (chipNamesRowIndex) {
                    final chipNamesRowItem = chipNamesRow[chipNamesRowIndex];
                    return PrimaryButtonWidget(
                      key: Key(
                          'Key0ze_${chipNamesRowIndex}_of_${chipNamesRow.length}'),
                      buttonHeight: 30.0,
                      buttonName: valueOrDefault<String>(
                        widget!.chipName1,
                        'School',
                      ),
                      isDisabled: false,
                      buttonFontSize: 14.0,
                      borderColor:
                          FlutterFlowTheme.of(context).strokeButtonSecondary,
                      buttonGradientColor1: valueOrDefault<Color>(
                        _model.selectedChip ==
                                valueOrDefault<String>(
                                  widget!.chipName1,
                                  'School',
                                )
                            ? FlutterFlowTheme.of(context).buttonPrimaryDefault2
                            : FlutterFlowTheme.of(context)
                                .buttonSecondaryDefault,
                        FlutterFlowTheme.of(context).buttonSecondaryDefault,
                      ),
                      buttonGradientColor2: valueOrDefault<Color>(
                        _model.selectedChip ==
                                valueOrDefault<String>(
                                  widget!.chipName1,
                                  'School',
                                )
                            ? FlutterFlowTheme.of(context).buttonPrimaryDefault2
                            : FlutterFlowTheme.of(context)
                                .buttonSecondaryDefault,
                        FlutterFlowTheme.of(context).buttonSecondaryDefault,
                      ),
                      textColor: FlutterFlowTheme.of(context).textWhite,
                      onTap: () async {
                        _model.selectedChip = valueOrDefault<String>(
                          widget!.chipName1,
                          'School',
                        );
                        safeSetState(() {});
                      },
                    );
                  }),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
