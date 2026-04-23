import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'track_dash_card_with_image_model.dart';
export 'track_dash_card_with_image_model.dart';

class TrackDashCardWithImageWidget extends StatefulWidget {
  const TrackDashCardWithImageWidget({
    super.key,
    this.title,
    this.description,
    this.image,
    this.itemSpacing,
  });

  final String? title;
  final String? description;
  final String? image;
  final double? itemSpacing;

  @override
  State<TrackDashCardWithImageWidget> createState() =>
      _TrackDashCardWithImageWidgetState();
}

class _TrackDashCardWithImageWidgetState
    extends State<TrackDashCardWithImageWidget> {
  late TrackDashCardWithImageModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TrackDashCardWithImageModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width * 1.0,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).bGCardPrimary1,
            FlutterFlowTheme.of(context).bGCardPrimary2
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Padding(
        padding: EdgeInsets.all(23.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        valueOrDefault<String>(
                          widget!.title,
                          '[title]',
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              fontSize: 18.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.normal,
                            ),
                      ),
                      Text(
                        valueOrDefault<String>(
                          widget!.description,
                          '[description]',
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: FlutterFlowTheme.of(context).textSecondary,
                              fontSize: 12.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.normal,
                            ),
                      ),
                    ].divide(SizedBox(height: 8.0)),
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: FlutterFlowTheme.of(context).iconSecondary,
                  size: 24.0,
                ),
              ].divide(SizedBox(width: 8.0)),
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(4.0),
              child: Image.network(
                widget!.image!,
                width: MediaQuery.sizeOf(context).width * 1.0,
                height: 192.0,
                fit: BoxFit.cover,
              ),
            ),
          ].divide(SizedBox(
              height: valueOrDefault<double>(
            widget!.itemSpacing,
            4.0,
          ))),
        ),
      ),
    );
  }
}
