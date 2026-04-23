import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'mindfulness_customizable_food_overview_single_card_model.dart';
export 'mindfulness_customizable_food_overview_single_card_model.dart';

class MindfulnessCustomizableFoodOverviewSingleCardWidget
    extends StatefulWidget {
  const MindfulnessCustomizableFoodOverviewSingleCardWidget({
    super.key,
    required this.title,
    required this.favoriteIconAction,
    required this.image,
    this.itemDescription,
    required this.isImageVisible,
    required this.isFavoriteIconVisible,
    this.innerPadding,
  });

  final String? title;
  final Future Function()? favoriteIconAction;
  final String? image;
  final String? itemDescription;
  final bool? isImageVisible;
  final bool? isFavoriteIconVisible;
  final double? innerPadding;

  @override
  State<MindfulnessCustomizableFoodOverviewSingleCardWidget> createState() =>
      _MindfulnessCustomizableFoodOverviewSingleCardWidgetState();
}

class _MindfulnessCustomizableFoodOverviewSingleCardWidgetState
    extends State<MindfulnessCustomizableFoodOverviewSingleCardWidget> {
  late MindfulnessCustomizableFoodOverviewSingleCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(
        context, () => MindfulnessCustomizableFoodOverviewSingleCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxWidth: 343.0,
      ),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: 5.0,
            color: Color(0x1C0C3805),
            offset: Offset(
              0.0,
              1.0,
            ),
          )
        ],
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).cardGradient1,
            FlutterFlowTheme.of(context).cardGradient2
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokePrimary,
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(valueOrDefault<double>(
          widget!.innerPadding,
          12.0,
        )),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget!.isImageVisible ?? true)
              Container(
                width: double.infinity,
                height: 169.0,
                decoration: BoxDecoration(),
                child: Stack(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(1.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4.0),
                        child: Image.network(
                          valueOrDefault<String>(
                            widget!.image,
                            'https://images.unsplash.com/photo-1512620230221-c041ac15d906?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxMHx8Y2FjdHVzfGVufDB8fHx8MTc1MDc1MjIyMnww&ixlib=rb-4.1.0&q=80&w=1080',
                          ),
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            Row(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Align(
                          alignment: AlignmentDirectional(-1.0, 0.0),
                          child: Text(
                            valueOrDefault<String>(
                              widget!.title,
                              'Title',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  fontSize: 18.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ),
                        if (widget!.itemDescription != null &&
                            widget!.itemDescription != '')
                          Align(
                            alignment: AlignmentDirectional(-1.0, 0.0),
                            child: Text(
                              valueOrDefault<String>(
                                widget!.itemDescription,
                                'Item Description',
                              ).maybeHandleOverflow(
                                maxChars: 200,
                                replacement: '…',
                              ),
                              textAlign: TextAlign.start,
                              maxLines: 2,
                              style: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    letterSpacing: 0.0,
                                  ),
                            ),
                          ),
                      ].divide(SizedBox(height: 8.0)),
                    ),
                  ),
                ),
                if (widget!.isFavoriteIconVisible ?? true)
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      await widget.favoriteIconAction?.call();
                      _model.isFavourite = !_model.isFavourite;
                      safeSetState(() {});
                    },
                    child: Icon(
                      Icons.favorite,
                      color: valueOrDefault<Color>(
                        _model.isFavourite
                            ? Color(0xFFED5165)
                            : FlutterFlowTheme.of(context).iconTertiary,
                        FlutterFlowTheme.of(context).icon,
                      ),
                      size: 24.0,
                    ),
                  ),
              ].divide(SizedBox(width: 8.0)),
            ),
          ].divide(SizedBox(height: 9.0)),
        ),
      ),
    );
  }
}
