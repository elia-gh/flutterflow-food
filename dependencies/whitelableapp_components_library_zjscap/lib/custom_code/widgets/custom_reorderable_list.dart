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

class CustomReorderableList extends StatefulWidget {
  const CustomReorderableList({
    super.key,
    this.width,
    this.height,
    required this.items,
    required this.reorderIcon,
    this.onEditPressed,
    this.onDeletePressed,
    this.onReorder,
    required this.editIcon,
    required this.deleteIcon,
    required this.textColor,
  });

  final double? width;
  final double? height;
  final List<String> items;
  final Widget reorderIcon;
  final Future Function(int index)? onEditPressed;
  final Future Function(int index)? onDeletePressed;
  final Future Function(int oldIndex, int newIndex)? onReorder;
  final Widget editIcon;
  final Widget deleteIcon;
  final Color textColor;

  @override
  State<CustomReorderableList> createState() => _CustomReorderableListState();
}

class _CustomReorderableListState extends State<CustomReorderableList> {
  late List<String> _items;

  @override
  void initState() {
    super.initState();
    _items = widget.items;
  }

  @override
  void didUpdateWidget(CustomReorderableList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.items != oldWidget.items) {
      setState(() {
        _items = widget.items;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // The ReorderableListView.builder will now handle the empty case by displaying nothing.
    return Container(
      width: widget.width,
      height: widget.height,
      child: ReorderableListView.builder(
        shrinkWrap: true,
        physics: const ClampingScrollPhysics(),
        itemCount: _items.length,
        buildDefaultDragHandles: false,
        itemBuilder: (context, index) {
          final title = _items[index];

          return Card(
            key: Key(title + '_$index'),
            color: Colors.transparent,
            elevation: 0,
            child: ListTile(
              // REMOVES extra padding around the content
              contentPadding: EdgeInsets.zero,
              // REDUCES the minimum space reserved for the leading icon
              minLeadingWidth: 0,
              horizontalTitleGap: 8,
              leading: ReorderableDragStartListener(
                index: index,
                child: widget.reorderIcon,
              ),
              title: Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  color: widget.textColor,
                ),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () {
                      widget.onEditPressed?.call(index);
                    },
                    child: widget.editIcon,
                  ),
                  const SizedBox(width: 16),
                  GestureDetector(
                    onTap: () {
                      widget.onDeletePressed?.call(index);
                    },
                    child: widget.deleteIcon,
                  ),
                ],
              ),
            ),
          );
        },
        onReorder: (int oldIndex, int newIndex) {
          setState(() {
            if (oldIndex < newIndex) {
              newIndex -= 1;
            }
            final String item = _items.removeAt(oldIndex);
            _items.insert(newIndex, item);
          });
          widget.onReorder?.call(oldIndex, newIndex);
        },
      ),
    );
  }
}
