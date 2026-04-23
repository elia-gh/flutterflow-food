import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'collection_cards_model.dart';
export 'collection_cards_model.dart';

class CollectionCardsWidget extends StatefulWidget {
  const CollectionCardsWidget({
    super.key,
    this.containerRadius,
    this.containerBGColor,
    this.containerInnerPadding,
    this.numberOfItems,
    this.subtext,
    this.subtextColor,
    this.subtextFontSize,
    this.collectionName,
    this.collectionNameSize,
    this.collectionNameColor,
    this.images,
    this.imageHeight,
    this.onEditTapAction,
    this.category,
  });

  final double? containerRadius;
  final Color? containerBGColor;
  final double? containerInnerPadding;
  final int? numberOfItems;
  final String? subtext;
  final Color? subtextColor;
  final double? subtextFontSize;
  final String? collectionName;
  final double? collectionNameSize;
  final Color? collectionNameColor;
  final List<String>? images;
  final double? imageHeight;
  final Future Function()? onEditTapAction;
  final String? category;

  @override
  State<CollectionCardsWidget> createState() => _CollectionCardsWidgetState();
}

class _CollectionCardsWidgetState extends State<CollectionCardsWidget> {
  late CollectionCardsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CollectionCardsModel());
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
        boxShadow: [
          BoxShadow(
            blurRadius: 4.0,
            color: FlutterFlowTheme.of(context).dropShadowM,
            offset: Offset(
              2.0,
              2.0,
            ),
          )
        ],
        gradient: LinearGradient(
          colors: [
            FlutterFlowTheme.of(context).cardGradient1,
            FlutterFlowTheme.of(context).cardGradient2
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, -0.87),
          end: AlignmentDirectional(1.0, 0.87),
        ),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokePrimary,
          width: 2.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(valueOrDefault<double>(
          widget!.containerInnerPadding,
          12.0,
        )),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Builder(
              builder: (context) {
                final images =
                    (widget!.images?.map((e) => e).toList()?.toList() ?? [])
                        .take(3)
                        .toList();

                return MasonryGridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: valueOrDefault<int>(
                      widget!.images?.length == 1 ? 1 : 2,
                      2,
                    ),
                  ),
                  crossAxisSpacing: 8.0,
                  mainAxisSpacing: 8.0,
                  itemCount: images.length,
                  shrinkWrap: true,
                  itemBuilder: (context, imagesIndex) {
                    final imagesItem = images[imagesIndex];
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.network(
                        imagesItem,
                        width: double.infinity,
                        height: valueOrDefault<double>(
                          () {
                            if (imagesIndex == 0) {
                              return widget!.imageHeight;
                            } else if ((widget!.images?.length == 2) &&
                                (imagesIndex == 1)) {
                              return widget!.imageHeight;
                            } else {
                              return (((widget!.imageHeight!) -
                                      ((widget!.containerInnerPadding!) - 4)) /
                                  2);
                            }
                          }(),
                          168.0,
                        ),
                        fit: BoxFit.cover,
                      ),
                    );
                  },
                );
              },
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional(-1.0, 0.0),
                      child: Text(
                        valueOrDefault<String>(
                          widget!.collectionName,
                          '--',
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: valueOrDefault<Color>(
                                widget!.collectionNameColor,
                                FlutterFlowTheme.of(context).textPrimary,
                              ),
                              fontSize: valueOrDefault<double>(
                                widget!.collectionNameSize,
                                16.0,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                    ),
                  ),
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      await widget.onEditTapAction?.call();
                    },
                    child: FaIcon(
                      FontAwesomeIcons.pencilAlt,
                      color: FlutterFlowTheme.of(context).iconSecondary,
                      size: 16.0,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  if (widget!.category != null && widget!.category != '')
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 8.0, 0.0),
                      child: Material(
                        color: Colors.transparent,
                        elevation: 3.0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50.0),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).cardGradient2,
                            borderRadius: BorderRadius.circular(50.0),
                            border: Border.all(
                              color: FlutterFlowTheme.of(context)
                                  .iconButtonOutline,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                8.0, 2.0, 8.0, 2.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Container(
                                  width: 6.0,
                                  height: 6.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .buttonPrimaryDefault,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      6.0, 0.0, 0.0, 0.0),
                                  child: Text(
                                    valueOrDefault<String>(
                                      widget!.category,
                                      '--',
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'SF Pro Display',
                                          package:
                                              'whitelableapp_components_library_zjscap',
                                          color: FlutterFlowTheme.of(context)
                                              .buttonPrimaryDefault,
                                          letterSpacing: 0.0,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  Align(
                    alignment: AlignmentDirectional(-1.0, 0.0),
                    child: Text(
                      '${widget!.numberOfItems?.toString()} ${widget!.subtext}',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: valueOrDefault<Color>(
                              widget!.subtextColor,
                              FlutterFlowTheme.of(context).textSecondary,
                            ),
                            fontSize: valueOrDefault<double>(
                              widget!.subtextFontSize,
                              14.0,
                            ),
                            letterSpacing: 0.0,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
