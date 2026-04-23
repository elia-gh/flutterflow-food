import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:whitelableapp_components_library_zjscap/buttons/button/secondary_button/secondary_button_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:flutter/material.dart';
import 'custom_date_range_picker_component_model.dart';
export 'custom_date_range_picker_component_model.dart';

class CustomDateRangePickerComponentWidget extends StatefulWidget {
  const CustomDateRangePickerComponentWidget({
    super.key,
    String? initialStartDate,
    String? initialEndDate,
    this.minDate,
    this.maxDate,
    required this.onDateRangeSelected,
  })  : this.initialStartDate = initialStartDate ?? '2025-07-01',
        this.initialEndDate = initialEndDate ?? '2025-07-31';

  final String initialStartDate;
  final String initialEndDate;
  final String? minDate;
  final String? maxDate;
  final Future Function(DateTime? start, DateTime? end)? onDateRangeSelected;

  @override
  State<CustomDateRangePickerComponentWidget> createState() =>
      _CustomDateRangePickerComponentWidgetState();
}

class _CustomDateRangePickerComponentWidgetState
    extends State<CustomDateRangePickerComponentWidget> {
  late CustomDateRangePickerComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CustomDateRangePickerComponentModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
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
      height: 350.0,
      child: custom_widgets.CustomDateRangePicker(
        width: double.infinity,
        height: 350.0,
        initialStartDate:
            functions.convertDateStringtoDateTime(widget.initialStartDate),
        firstDate: functions.convertDateStringtoDateTime(widget.minDate!),
        lastDate: functions.convertDateStringtoDateTime(widget.maxDate!),
        initialEndDate:
            functions.convertDateStringtoDateTime(widget.initialEndDate),
        onDateRangeSelected: (start, end) async {
          await widget.onDateRangeSelected?.call(
            start,
            end,
          );
        },
        cancelButton: () =>
            whitelableapp_components_library_zjscap.SecondaryButtonWidget(
          buttonName: 'Cancel',
          isDisabled: false,
          buttonFontSize: 14.0,
          buttonWidth: 70.0,
          buttonHeight: 35.0,
          onTap: () async {
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}
