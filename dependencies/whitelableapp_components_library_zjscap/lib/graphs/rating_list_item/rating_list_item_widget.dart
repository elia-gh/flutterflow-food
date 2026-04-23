import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'rating_list_item_model.dart';
export 'rating_list_item_model.dart';

class RatingListItemWidget extends StatefulWidget {
  const RatingListItemWidget({
    super.key,
    required this.ratingValue,
    required this.itemCount,
    required this.activeColor,
    required this.inactiveColor,
    required this.iconSize,
    required this.ratingTextValue,
    required this.fontSize,
    bool? showDivider,
  }) : this.showDivider = showDivider ?? false;

  final double? ratingValue;
  final int? itemCount;
  final Color? activeColor;
  final Color? inactiveColor;
  final double? iconSize;
  final String? ratingTextValue;
  final double? fontSize;
  final bool showDivider;

  @override
  State<RatingListItemWidget> createState() => _RatingListItemWidgetState();
}

class _RatingListItemWidgetState extends State<RatingListItemWidget> {
  late RatingListItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RatingListItemModel());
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
      decoration: BoxDecoration(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RatingBarIndicator(
            itemBuilder: (context, index) => Icon(
              Icons.star_rounded,
              color: valueOrDefault<Color>(
                widget!.activeColor,
                FlutterFlowTheme.of(context).buttonPrimaryDefault,
              ),
            ),
            direction: Axis.horizontal,
            rating: valueOrDefault<double>(
              widget!.ratingValue,
              0.0,
            ),
            unratedColor: valueOrDefault<Color>(
              widget!.inactiveColor,
              FlutterFlowTheme.of(context).buttonSecondaryDefault,
            ),
            itemCount: valueOrDefault<int>(
              widget!.itemCount,
              5,
            ),
            itemSize: valueOrDefault<double>(
              widget!.iconSize,
              24.0,
            ),
          ),
          Text(
            valueOrDefault<String>(
              widget!.ratingTextValue,
              '--',
            ),
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'SF Pro Display',
                  package: 'whitelableapp_components_library_zjscap',
                  fontSize: valueOrDefault<double>(
                    widget!.fontSize,
                    14.0,
                  ),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.normal,
                ),
          ),
          if (widget!.showDivider)
            Divider(
              height: 1.0,
              thickness: 1.0,
              color: FlutterFlowTheme.of(context).strokeSecondary,
            ),
        ].divide(SizedBox(height: 8.0)),
      ),
    );
  }
}
