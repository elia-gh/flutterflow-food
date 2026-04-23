import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'list_arrow_icon_test_model.dart';
export 'list_arrow_icon_test_model.dart';

class ListArrowIconTestWidget extends StatefulWidget {
  const ListArrowIconTestWidget({
    super.key,
    this.label,
    this.icon,
    this.onTap,
    bool? hasIcon,
    bool? hasSubtext,
    this.subLabel,
    this.subLabelSize,
    this.subLabelColor,
    this.labelSize,
    this.labelColor,
    this.checkboxSize,
  })  : this.hasIcon = hasIcon ?? false,
        this.hasSubtext = hasSubtext ?? false;

  final String? label;
  final Widget? icon;
  final Future Function()? onTap;
  final bool hasIcon;
  final bool hasSubtext;
  final String? subLabel;
  final double? subLabelSize;
  final Color? subLabelColor;
  final double? labelSize;
  final Color? labelColor;
  final double? checkboxSize;

  @override
  State<ListArrowIconTestWidget> createState() =>
      _ListArrowIconTestWidgetState();
}

class _ListArrowIconTestWidgetState extends State<ListArrowIconTestWidget> {
  late ListArrowIconTestModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListArrowIconTestModel());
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
        InkWell(
          splashColor: Colors.transparent,
          focusColor: Colors.transparent,
          hoverColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () async {
            await widget.onTap?.call();
          },
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: valueOrDefault<double>(
                        widget!.checkboxSize,
                        20.0,
                      ),
                      height: valueOrDefault<double>(
                        widget!.checkboxSize,
                        20.0,
                      ),
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).checkboxTest,
                        shape: BoxShape.circle,
                      ),
                      child: Opacity(
                        opacity: 0.4,
                        child: widget!.icon!,
                      ),
                    ),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            valueOrDefault<String>(
                              widget!.label,
                              'Add a recent spirometry (lung-function) report',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: valueOrDefault<Color>(
                                    widget!.labelColor,
                                    FlutterFlowTheme.of(context).textPrimary,
                                  ),
                                  fontSize: valueOrDefault<double>(
                                    widget!.labelSize,
                                    14.0,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                          Text(
                            valueOrDefault<String>(
                              widget!.subLabel,
                              'Upload a spirometry report taken within the last 12 months.',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  color: valueOrDefault<Color>(
                                    widget!.subLabelColor,
                                    FlutterFlowTheme.of(context).textSecondary,
                                  ),
                                  fontSize: valueOrDefault<double>(
                                    widget!.subLabelSize,
                                    10.0,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.normal,
                                  lineHeight: 1.4,
                                ),
                          ),
                        ].divide(SizedBox(height: 2.0)),
                      ),
                    ),
                  ].divide(SizedBox(width: 8.0)),
                ),
              ),
              widget!.icon!,
            ].divide(SizedBox(width: 8.0)),
          ),
        ),
        Divider(
          thickness: 1.0,
          color: Color(0x1A000000),
        ),
      ],
    );
  }
}
