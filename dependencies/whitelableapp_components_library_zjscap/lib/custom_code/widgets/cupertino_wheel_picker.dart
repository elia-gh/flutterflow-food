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

class CupertinoWheelPicker extends StatefulWidget {
  const CupertinoWheelPicker({
    super.key,
    this.width,
    this.height,
    required this.items,
    this.initialIndex,
    required this.onSelected,
    this.fontSize,
    this.fontColor,
    this.bgColor,
    this.fontFamily,
  });

  final double? width;
  final double? height;
  final List<String> items;
  final int? initialIndex;
  final Future Function(String selectedValue) onSelected;
  final double? fontSize;
  final Color? fontColor;
  final Color? bgColor;
  final String? fontFamily;

  @override
  State<CupertinoWheelPicker> createState() => _CupertinoWheelPickerState();
}

class _CupertinoWheelPickerState extends State<CupertinoWheelPicker> {
  late int _selectedIndex;
  late FixedExtentScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _selectedIndex =
        _normalizeIndex(widget.initialIndex ?? 0, widget.items.length);
    _scrollController =
        FixedExtentScrollController(initialItem: _selectedIndex);

    // 🔹 Fire the initial selection once so parent knows the starting value.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && widget.items.isNotEmpty) {
        widget.onSelected(widget.items[_selectedIndex]);
      }
    });
  }

  @override
  void didUpdateWidget(covariant CupertinoWheelPicker oldWidget) {
    super.didUpdateWidget(oldWidget);

    // If items list changed length/content, make sure index stays valid.
    if (oldWidget.items != widget.items) {
      final newIndex = _normalizeIndex(_selectedIndex, widget.items.length);
      if (newIndex != _selectedIndex) {
        setState(() => _selectedIndex = newIndex);
        _scrollController.jumpToItem(_selectedIndex);
      }
    }

    // If initialIndex changed upstream, reflect it here.
    if (oldWidget.initialIndex != widget.initialIndex &&
        widget.initialIndex != null) {
      final newIndex =
          _normalizeIndex(widget.initialIndex!, widget.items.length);
      if (newIndex != _selectedIndex) {
        setState(() => _selectedIndex = newIndex);
        _scrollController.jumpToItem(_selectedIndex);
        // Optionally notify parent on programmatic change:
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && widget.items.isNotEmpty) {
            widget.onSelected(widget.items[_selectedIndex]);
          }
        });
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  int _normalizeIndex(int idx, int len) {
    if (len == 0) return 0;
    if (idx < 0) return 0;
    if (idx >= len) return len - 1;
    return idx;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height ?? 200,
      color: widget.bgColor ??
          CupertinoColors.systemBackground.resolveFrom(context),
      child: CupertinoPicker(
        scrollController: _scrollController,
        itemExtent: 36.0,
        useMagnifier: true,
        magnification: 1.1,
        selectionOverlay: Container(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                color: CupertinoColors.systemGrey.withOpacity(0.5),
                width: 0.5,
              ),
              bottom: BorderSide(
                color: CupertinoColors.systemGrey.withOpacity(0.5),
                width: 0.5,
              ),
            ),
          ),
        ),
        onSelectedItemChanged: (index) {
          if (index == _selectedIndex)
            return; // avoid redundant setState/callback
          setState(() => _selectedIndex = index);
          if (widget.items.isNotEmpty) {
            widget.onSelected(widget.items[index]);
          }
        },
        children: List.generate(
          widget.items.length,
          (index) {
            final isSelected = index == _selectedIndex;
            final baseFontSize = widget.fontSize ?? 16.0;
            return Center(
              child: Text(
                widget.items[index],
                style: TextStyle(
                  fontSize: isSelected ? baseFontSize : baseFontSize - 4,
                  color: widget.fontColor ?? CupertinoColors.label,
                  fontFamily: widget.fontFamily,
                  // fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
