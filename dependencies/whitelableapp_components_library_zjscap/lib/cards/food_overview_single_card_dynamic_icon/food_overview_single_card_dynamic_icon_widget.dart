import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/image_and_video_content/profile_icon/profile_icon_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'food_overview_single_card_dynamic_icon_model.dart';
export 'food_overview_single_card_dynamic_icon_model.dart';

class FoodOverviewSingleCardDynamicIconWidget extends StatefulWidget {
  const FoodOverviewSingleCardDynamicIconWidget({
    super.key,
    required this.title,
    this.iconAction,
    required this.image,
    this.date,
    required this.icon,
    this.description,
    required this.profileImage,
    this.cardBg,
    this.cardBg2,
    this.titleColor,
  });

  final String? title;
  final Future Function()? iconAction;
  final String? image;
  final String? date;
  final Widget? icon;
  final String? description;
  final String? profileImage;
  final Color? cardBg;
  final Color? cardBg2;
  final Color? titleColor;

  @override
  State<FoodOverviewSingleCardDynamicIconWidget> createState() =>
      _FoodOverviewSingleCardDynamicIconWidgetState();
}

class _FoodOverviewSingleCardDynamicIconWidgetState
    extends State<FoodOverviewSingleCardDynamicIconWidget> {
  late FoodOverviewSingleCardDynamicIconModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model =
        createModel(context, () => FoodOverviewSingleCardDynamicIconModel());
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
            blurRadius: 11.0,
            color: Color(0x1C0C3805),
            offset: Offset(
              0.0,
              4.0,
            ),
          )
        ],
        gradient: LinearGradient(
          colors: [
            valueOrDefault<Color>(
              widget!.cardBg,
              FlutterFlowTheme.of(context).bGCardPrimary1,
            ),
            valueOrDefault<Color>(
              widget!.cardBg2,
              FlutterFlowTheme.of(context).bGCardPrimary2,
            )
          ],
          stops: [0.0, 0.6],
          begin: AlignmentDirectional(-1.0, 0.87),
          end: AlignmentDirectional(1.0, -0.87),
        ),
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Flexible(
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      wrapWithModel(
                        model: _model.profileIconModel,
                        updateCallback: () => safeSetState(() {}),
                        child: ProfileIconWidget(
                          image: widget!.profileImage!,
                          bgColor:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          imageWidth: 36.0,
                          imageHeight: 36.0,
                          hasButton: false,
                          hasGradientBorder: false,
                          onTapIcon: () async {},
                        ),
                      ),
                      Flexible(
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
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
                                        color: valueOrDefault<Color>(
                                          widget!.titleColor,
                                          FlutterFlowTheme.of(context)
                                              .textPrimary,
                                        ),
                                        fontSize: 18.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                              ),
                            ].divide(SizedBox(height: 4.0)),
                          ),
                        ),
                      ),
                    ].divide(SizedBox(width: 8.0)),
                  ),
                ),
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    await widget.iconAction?.call();
                    _model.isFavourite = !_model.isFavourite;
                    safeSetState(() {});
                  },
                  child: widget!.icon!,
                ),
              ].divide(SizedBox(width: 8.0)),
            ),
            Align(
              alignment: AlignmentDirectional(-1.0, 0.0),
              child: Text(
                valueOrDefault<String>(
                  widget!.description,
                  '--',
                ).maybeHandleOverflow(
                  maxChars: 110,
                  replacement: '…',
                ),
                textAlign: TextAlign.start,
                maxLines: 2,
                style: FlutterFlowTheme.of(context).labelMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      letterSpacing: 0.0,
                    ),
              ),
            ),
            Align(
              alignment: AlignmentDirectional(-1.0, 0.0),
              child: Text(
                valueOrDefault<String>(
                  widget!.date,
                  'Date',
                ),
                textAlign: TextAlign.start,
                style: FlutterFlowTheme.of(context).labelMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      fontSize: 12.0,
                      letterSpacing: 0.0,
                    ),
              ),
            ),
          ].divide(SizedBox(height: 12.0)),
        ),
      ),
    );
  }
}
