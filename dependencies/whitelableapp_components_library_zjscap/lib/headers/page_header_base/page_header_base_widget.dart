import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'page_header_base_model.dart';
export 'page_header_base_model.dart';

class PageHeaderBaseWidget extends StatefulWidget {
  const PageHeaderBaseWidget({
    super.key,
    this.backButton,
    required this.aiTitle,
    this.buttonGroup,
  });

  final Widget Function()? backButton;
  final Widget Function()? aiTitle;
  final Widget Function()? buttonGroup;

  @override
  State<PageHeaderBaseWidget> createState() => _PageHeaderBaseWidgetState();
}

class _PageHeaderBaseWidgetState extends State<PageHeaderBaseWidget> {
  late PageHeaderBaseModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PageHeaderBaseModel());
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
        color: Colors.transparent,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Builder(builder: (_) {
            return widget.backButton != null
                ? widget.backButton!()
                : SizedBox.shrink();
          }),
          Builder(builder: (_) {
            return widget.aiTitle != null
                ? widget.aiTitle!()
                : SizedBox.shrink();
          }),
          Builder(builder: (_) {
            return widget.buttonGroup != null
                ? widget.buttonGroup!()
                : SizedBox.shrink();
          }),
        ].divide(SizedBox(width: 4.0)),
      ),
    );
  }
}
