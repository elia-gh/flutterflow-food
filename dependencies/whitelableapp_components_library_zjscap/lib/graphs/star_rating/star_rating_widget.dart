import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'star_rating_model.dart';
export 'star_rating_model.dart';

class StarRatingWidget extends StatefulWidget {
  const StarRatingWidget({
    super.key,
    required this.itemsCount,
    required this.iconSize,
    required this.activeColor,
    required this.inactiveColor,
    required this.initialRating,
  });

  final int? itemsCount;
  final double? iconSize;
  final Color? activeColor;
  final Color? inactiveColor;
  final double? initialRating;

  @override
  State<StarRatingWidget> createState() => _StarRatingWidgetState();
}

class _StarRatingWidgetState extends State<StarRatingWidget> {
  late StarRatingModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StarRatingModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(),
      child: RatingBar.builder(
        onRatingUpdate: (newValue) =>
            safeSetState(() => _model.ratingBarValue = newValue),
        itemBuilder: (context, index) => Icon(
          Icons.star_rounded,
          color: valueOrDefault<Color>(
            widget!.activeColor,
            FlutterFlowTheme.of(context).primary,
          ),
        ),
        direction: Axis.horizontal,
        initialRating: _model.ratingBarValue ??= valueOrDefault<double>(
          widget!.initialRating,
          0.0,
        ),
        unratedColor: valueOrDefault<Color>(
          widget!.inactiveColor,
          Colors.white,
        ),
        itemCount: valueOrDefault<int>(
          widget!.itemsCount,
          5,
        ),
        itemSize: valueOrDefault<double>(
          widget!.iconSize,
          24.0,
        ),
        glowColor: valueOrDefault<Color>(
          widget!.activeColor,
          FlutterFlowTheme.of(context).primary,
        ),
      ),
    );
  }
}
