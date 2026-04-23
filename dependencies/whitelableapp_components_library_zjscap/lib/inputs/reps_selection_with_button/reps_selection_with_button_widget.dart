import '/buttons/button/primary_button/primary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/inputs/custom_dropdown_selection/custom_dropdown_selection_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'reps_selection_with_button_model.dart';
export 'reps_selection_with_button_model.dart';

class RepsSelectionWithButtonWidget extends StatefulWidget {
  const RepsSelectionWithButtonWidget({
    super.key,
    required this.repsList,
    required this.weightList,
    required this.dropdownData,
    this.dropdownHintText,
    this.dropdownInitialValue,
    double? dropdownWidth,
    String? dropdownLabel,
    required this.buttonAction,
  })  : this.dropdownWidth = dropdownWidth ?? 200.0,
        this.dropdownLabel = dropdownLabel ?? 'Label';

  final List<String>? repsList;
  final List<String>? weightList;
  final List<String>? dropdownData;
  final String? dropdownHintText;
  final String? dropdownInitialValue;
  final double dropdownWidth;
  final String dropdownLabel;
  final Future Function()? buttonAction;

  @override
  State<RepsSelectionWithButtonWidget> createState() =>
      _RepsSelectionWithButtonWidgetState();
}

class _RepsSelectionWithButtonWidgetState
    extends State<RepsSelectionWithButtonWidget> {
  late RepsSelectionWithButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RepsSelectionWithButtonModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        wrapWithModel(
          model: _model.customDropdownSelectionModel,
          updateCallback: () => safeSetState(() {}),
          child: CustomDropdownSelectionWidget(
            label: widget!.dropdownLabel,
            hintText: widget!.dropdownHintText!,
            selectedValue: widget!.dropdownInitialValue,
            width: widget!.dropdownWidth,
            options: widget!.dropdownData!,
          ),
        ),
        wrapWithModel(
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
      ],
    );
  }
}
