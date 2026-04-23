// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter/cupertino.dart'; // Needed for CupertinoPicker

class CupertinoDateWheelPicker extends StatefulWidget {
  const CupertinoDateWheelPicker({
    super.key,
    this.width,
    this.height,
    this.initialDate,
    this.startYear = 1900,
    this.endYear,
    required this.onDateChanged,
    this.pickerHeight = 200,
    this.fontSize,
    this.fontColor,
    this.fontFamily,
  });

  final double? width;
  final double? height;
  final DateTime? initialDate;
  final int startYear;
  final int? endYear;
  final Future Function(DateTime selectedDate) onDateChanged;
  final double pickerHeight;
  final double? fontSize;
  final Color? fontColor;
  final String? fontFamily;

  @override
  State<CupertinoDateWheelPicker> createState() =>
      _CupertinoDateWheelPickerState();
}

class _CupertinoDateWheelPickerState extends State<CupertinoDateWheelPicker> {
  final List<String> _months = const [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December'
  ];

  late List<String> _years;
  late List<String> _days;

  late int _monthIndex;
  late int _dayIndex;
  late int _yearIndex;

  int get _endYear => widget.endYear ?? DateTime.now().year;

  DateTime get _selectedDate => DateTime(
        int.parse(_years[_yearIndex]),
        _monthIndex + 1,
        int.parse(_days[_dayIndex]),
      );

  @override
  void initState() {
    super.initState();

    // build years range
    _years = List.generate(
      _endYear - widget.startYear + 1,
      (i) => (widget.startYear + i).toString(),
    );

    final init = widget.initialDate ?? DateTime.now();
    final initYear = init.year.clamp(widget.startYear, _endYear);

    _monthIndex = (init.month - 1).clamp(0, 11);
    _yearIndex = _years.indexOf(initYear.toString());
    if (_yearIndex < 0) _yearIndex = 0;

    _days = _generateDaysForMonth(initYear, _monthIndex + 1);
    final dayStr = init.day.toString();
    _dayIndex = _days.indexOf(dayStr);
    if (_dayIndex < 0) _dayIndex = _days.length - 1;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onDateChanged(_selectedDate);
    });
  }

  List<String> _generateDaysForMonth(int year, int month) {
    final daysInMonth = DateTime(year, month + 1, 0).day;
    return List.generate(daysInMonth, (i) => (i + 1).toString());
  }

  void _updateDaysForMonthYear(int year, int month) {
    final newDays = _generateDaysForMonth(year, month);
    setState(() {
      _days = newDays;
      if (_dayIndex >= _days.length) {
        _dayIndex = _days.length - 1;
      }
    });
  }

  Future<void> _onMonthSelected(int index) async {
    setState(() => _monthIndex = index);
    _updateDaysForMonthYear(int.parse(_years[_yearIndex]), _monthIndex + 1);
    widget.onDateChanged(_selectedDate);
  }

  Future<void> _onDaySelected(int index) async {
    setState(() => _dayIndex = index);
    widget.onDateChanged(_selectedDate);
  }

  Future<void> _onYearSelected(int index) async {
    setState(() => _yearIndex = index);
    _updateDaysForMonthYear(int.parse(_years[_yearIndex]), _monthIndex + 1);
    widget.onDateChanged(_selectedDate);
  }

  Widget _buildPicker({
    required List<String> items,
    required int selectedIndex,
    required Function(int) onSelected,
  }) {
    return CupertinoPicker(
      scrollController: FixedExtentScrollController(initialItem: selectedIndex),
      itemExtent: 40,
      magnification: 1.2,
      useMagnifier: true,
      squeeze: 1.1,
      selectionOverlay: Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: CupertinoColors.separator, width: 1.0),
            bottom: BorderSide(color: CupertinoColors.separator, width: 1.0),
          ),
        ),
      ),
      onSelectedItemChanged: onSelected,
      children: List.generate(items.length, (i) {
        final isSelected = (i == selectedIndex);
        return Center(
          child: Text(
            items[i],
            style: TextStyle(
              fontSize: isSelected
                  ? (widget.fontSize ?? 20)
                  : (widget.fontSize ?? 20) * 0.85,
              fontWeight: isSelected ? FontWeight.w400 : FontWeight.w400,
              color: isSelected
                  ? (widget.fontColor ?? CupertinoColors.label)
                  : (widget.fontColor ?? CupertinoColors.label)
                      .withOpacity(0.5),
              fontFamily: widget.fontFamily,
            ),
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.pickerHeight,
      child: Row(
        children: [
          Expanded(
              flex: 2,
              child: _buildPicker(
                  items: _months,
                  selectedIndex: _monthIndex,
                  onSelected: _onMonthSelected)),
          Expanded(
              flex: 1,
              child: _buildPicker(
                  items: _days,
                  selectedIndex: _dayIndex,
                  onSelected: _onDaySelected)),
          Expanded(
              flex: 2,
              child: _buildPicker(
                  items: _years,
                  selectedIndex: _yearIndex,
                  onSelected: _onYearSelected)),
        ],
      ),
    );
  }
}
