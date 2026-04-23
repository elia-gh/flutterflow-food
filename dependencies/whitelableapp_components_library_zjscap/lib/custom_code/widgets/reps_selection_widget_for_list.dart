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

import 'package:flutter/cupertino.dart';

class RepsSelectionWidgetForList extends StatefulWidget {
  const RepsSelectionWidgetForList({
    super.key,
    this.width,
    this.height,
    this.repsList,
    this.weightsList,
  });

  final double? width;
  final double? height;

  final List<String>? repsList;
  final List<String>? weightsList;

  @override
  State<RepsSelectionWidgetForList> createState() =>
      RepsSelectionWidgetForListState();
}

class RepsSelectionWidgetForListState
    extends State<RepsSelectionWidgetForList> {
  static const double _kItemExtent = 32.0;
  List<String> get _repsList =>
      widget.repsList ?? const ['10 Reps', '11 Reps', '12 Reps', '13 Reps'];

  List<String> get _weightsList =>
      widget.weightsList ?? const ['90 lbs', '91 lbs', '92 lbs', '93 lbs'];

  int _selectedReps = 0;
  int _selectedWeight = 0;

  void _showPickerDialog() {
    int tempReps = _selectedReps;
    int tempWeight = _selectedWeight;

    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext context) => Container(
        height: 300,
        padding: const EdgeInsets.only(top: 6.0),
        margin: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        decoration: BoxDecoration(
          color: CupertinoColors.systemBackground.resolveFrom(context),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Set 1',
                      style: TextStyle(
                        fontSize: 20,
                        height: 1.2,
                        letterSpacing: 0.0,
                        color: Color(0xFF182248),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Row(
                      children: [
                        CupertinoButton(
                          padding: EdgeInsets.zero,
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Color(0xFFD7DEE6)),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'Remove',
                              style: TextStyle(
                                fontSize: 16.0,
                                color: Color(0xFF182248),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        CupertinoButton(
                          padding: EdgeInsets.zero,
                          onPressed: () {
                            setState(() {
                              _selectedReps = tempReps;
                              _selectedWeight = tempWeight;
                            });
                            Navigator.of(context).pop();
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Color(0xFF007AFF), // iOS-style blue
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'Save',
                              style: TextStyle(
                                fontSize: 16.0,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Dual pickers
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: CupertinoPicker(
                        scrollController: FixedExtentScrollController(
                            initialItem: _selectedReps),
                        itemExtent: _kItemExtent,
                        magnification: 1.22,
                        useMagnifier: true,
                        squeeze: 1.2,
                        onSelectedItemChanged: (int index) {
                          tempReps = index;
                        },
                        children: List<Widget>.generate(_repsList.length,
                            (int index) {
                          return Center(
                            child: Text(
                              _repsList[index],
                              style: const TextStyle(fontSize: 20.0),
                            ),
                          );
                        }),
                      ),
                    ),
                    Expanded(
                      child: CupertinoPicker(
                        scrollController: FixedExtentScrollController(
                            initialItem: _selectedWeight),
                        itemExtent: _kItemExtent,
                        magnification: 1.22,
                        useMagnifier: true,
                        squeeze: 1.2,
                        onSelectedItemChanged: (int index) {
                          tempWeight = index;
                        },
                        children: List<Widget>.generate(_weightsList.length,
                            (int index) {
                          return Center(
                            child: Text(
                              _weightsList[index],
                              style: const TextStyle(fontSize: 20.0),
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _showPickerDialog,
      child: Row(
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(width: 12),
                Text(
                  _repsList[_selectedReps].split(' ')[0],
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF182248),
                    letterSpacing: -0.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 2),
                const SizedBox(width: 12),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Padding(
                      padding: EdgeInsets.only(top: 12),
                      child: Text(
                        'REPS',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF607495),
                          letterSpacing: 1.1,
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Padding(
                      padding: EdgeInsets.only(top: 6),
                      child: Icon(
                        Icons.arrow_forward_ios,
                        size: 20,
                        color: Color(0xFF607495),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: 1,
            height: 36,
            margin: const EdgeInsets.symmetric(horizontal: 12),
            color: const Color(0xFFD7DEE6),
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  _weightsList[_selectedWeight].split(' ')[0],
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF182248),
                    letterSpacing: -0.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(width: 12),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Padding(
                      padding: EdgeInsets.only(top: 12),
                      child: Text(
                        'LBS',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF607495),
                          letterSpacing: 1.1,
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Padding(
                      padding: EdgeInsets.only(top: 6),
                      child: Icon(
                        Icons.arrow_forward_ios,
                        size: 20,
                        color: Color(0xFF607495),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
