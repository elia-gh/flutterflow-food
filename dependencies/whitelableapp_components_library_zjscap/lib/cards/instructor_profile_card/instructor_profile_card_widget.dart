import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'instructor_profile_card_model.dart';
export 'instructor_profile_card_model.dart';

class InstructorProfileCardWidget extends StatefulWidget {
  const InstructorProfileCardWidget({
    super.key,
    double? imageSize,
    required this.image,
    this.name,
    this.onCardTapAction,
    this.role,
    this.description,
    bool? showContent,
  })  : this.imageSize = imageSize ?? 64.0,
        this.showContent = showContent ?? false;

  final double imageSize;
  final String? image;

  /// instructor's full name
  final String? name;

  final Future Function()? onCardTapAction;
  final String? role;
  final String? description;
  final bool showContent;

  @override
  State<InstructorProfileCardWidget> createState() =>
      _InstructorProfileCardWidgetState();
}

class _InstructorProfileCardWidgetState
    extends State<InstructorProfileCardWidget> {
  late InstructorProfileCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => InstructorProfileCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        await widget.onCardTapAction?.call();
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              blurRadius: 16.0,
              color: FlutterFlowTheme.of(context).dropShadowM,
              offset: Offset(
                4.0,
                4.0,
              ),
            )
          ],
          gradient: LinearGradient(
            colors: [
              FlutterFlowTheme.of(context).bGCardPrimary1,
              FlutterFlowTheme.of(context).bGCardPrimary2
            ],
            stops: [0.0, 1.0],
            begin: AlignmentDirectional(0.0, -1.0),
            end: AlignmentDirectional(0, 1.0),
          ),
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(
            color: FlutterFlowTheme.of(context).strokePrimary,
            width: 1.0,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(12.0),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                    ),
                    child: Visibility(
                      visible: widget!.image != null && widget!.image != '',
                      child: Container(
                        width: valueOrDefault<double>(
                          widget!.imageSize,
                          40.0,
                        ),
                        height: valueOrDefault<double>(
                          widget!.imageSize,
                          40.0,
                        ),
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                        ),
                        child: Image.network(
                          valueOrDefault<String>(
                            widget!.image,
                            'https://qodeinteractive.com/qi-blocks-for-gutenberg/wp-content/uploads/2021/03/team-image-13.jpg',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Text(
                                valueOrDefault<String>(
                                  widget!.name,
                                  'Dr. Cam McDonald',
                                ).maybeHandleOverflow(
                                  maxChars: 50,
                                  replacement: '…',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context)
                                          .textPrimary,
                                      fontSize: 16.0,
                                      letterSpacing: 0.0,
                                      lineHeight: 1.5,
                                    ),
                              ),
                            ),
                          ].divide(SizedBox(width: 4.0)),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Text(
                                valueOrDefault<String>(
                                  widget!.role,
                                  'ph360 Parenting and Parenting360 Facilitator.',
                                ).maybeHandleOverflow(
                                  maxChars: 50,
                                  replacement: '…',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .customTextStyle4
                                    .override(
                                      fontFamily: 'SF Pro Display',
                                      package:
                                          'whitelableapp_components_library_zjscap',
                                      color: FlutterFlowTheme.of(context)
                                          .textSecondary,
                                      fontSize: 12.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                    ),
                              ),
                            ),
                          ].divide(SizedBox(width: 20.0)),
                        ),
                      ].divide(SizedBox(height: 6.0)),
                    ),
                  ),
                ].divide(SizedBox(width: 10.0)),
              ),
              if (widget!.description != null && widget!.description != ''
                  ? widget!.showContent
                  : true)
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: Text(
                        valueOrDefault<String>(
                          widget!.description,
                          'Amanda is a speaker, author, educator and leading expert in Personalized Health and the prevention of chronic pain. Her vision is to see a world free of chronic pain and disease. Amanda is entrepreneurial by nature and backs up strong intuition with solid grounding in systems, strategy, leadership and exposure. ',
                        ),
                        style:
                            FlutterFlowTheme.of(context).labelMedium.override(
                                  fontFamily: 'SF Pro Display',
                                  package:
                                      'whitelableapp_components_library_zjscap',
                                  letterSpacing: 0.0,
                                ),
                      ),
                    ),
                  ],
                ),
            ].divide(SizedBox(height: 12.0)),
          ),
        ),
      ),
    );
  }
}
