import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'list_item_card_model.dart';
export 'list_item_card_model.dart';

class ListItemCardWidget extends StatefulWidget {
  const ListItemCardWidget({
    super.key,
    required this.tabIcon,
    required this.title,
    required this.subtext,
    required this.onTap,
    this.containerDiameter,
    this.buttonDiameter,
    bool? showImage,
    this.imageSize,
    this.cardBgColor1,
    this.cardBgColo2,
    this.cardBorderColor,
    this.trailingIcon,
  }) : this.showImage = showImage ?? false;

  final Widget? tabIcon;
  final String? title;
  final String? subtext;
  final Future Function()? onTap;
  final int? containerDiameter;
  final double? buttonDiameter;
  final bool showImage;
  final double? imageSize;
  final Color? cardBgColor1;
  final Color? cardBgColo2;
  final Color? cardBorderColor;
  final Widget? trailingIcon;

  @override
  State<ListItemCardWidget> createState() => _ListItemCardWidgetState();
}

class _ListItemCardWidgetState extends State<ListItemCardWidget> {
  late ListItemCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListItemCardModel());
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
        await widget.onTap?.call();
      },
      child: Container(
        width: MediaQuery.sizeOf(context).width * 1.0,
        constraints: BoxConstraints(
          minHeight: 66.0,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              valueOrDefault<Color>(
                widget!.cardBgColor1,
                FlutterFlowTheme.of(context).bGCardPrimary1,
              ),
              valueOrDefault<Color>(
                widget!.cardBgColo2,
                FlutterFlowTheme.of(context).bGCardPrimary2,
              )
            ],
            stops: [0.0, 1.0],
            begin: AlignmentDirectional(-1.0, 0.0),
            end: AlignmentDirectional(1.0, 0),
          ),
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(
            color: valueOrDefault<Color>(
              widget!.cardBorderColor,
              FlutterFlowTheme.of(context).strokePrimary,
            ),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Builder(
                      builder: (context) {
                        if (widget!.showImage) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: Image.network(
                              'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/whitelableapp-components-library-zjscap/assets/0j1rg875yfxl/avatar3.jpg',
                              width: valueOrDefault<double>(
                                widget!.imageSize,
                                44.0,
                              ),
                              height: valueOrDefault<double>(
                                widget!.imageSize,
                                44.0,
                              ),
                              fit: BoxFit.cover,
                            ),
                          );
                        } else {
                          return Container(
                            width: 28.0,
                            height: 28.0,
                            child: Stack(
                              children: [
                                Container(
                                  width: valueOrDefault<double>(
                                    widget!.buttonDiameter,
                                    28.0,
                                  ),
                                  height: valueOrDefault<double>(
                                    widget!.buttonDiameter,
                                    28.0,
                                  ),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: FlutterFlowTheme.of(context)
                                          .strokeButtonSecondary,
                                      width: 1.0,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(1.0),
                                    child: Container(
                                      width: 24.0,
                                      height: 24.0,
                                      decoration: BoxDecoration(
                                        boxShadow: [
                                          BoxShadow(
                                            blurRadius: 0.0,
                                            color: FlutterFlowTheme.of(context)
                                                .dropShadowXs,
                                            offset: Offset(
                                              0.47,
                                              0.47,
                                            ),
                                            spreadRadius: 0.0,
                                          )
                                        ],
                                        gradient: LinearGradient(
                                          colors: [
                                            FlutterFlowTheme.of(context)
                                                .bGPopupGradientTop,
                                            FlutterFlowTheme.of(context)
                                                .bGPopupGradientBottom
                                          ],
                                          stops: [0.0, 1.0],
                                          begin:
                                              AlignmentDirectional(0.0, -1.0),
                                          end: AlignmentDirectional(0, 1.0),
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Align(
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0),
                                        child: widget!.tabIcon!,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }
                      },
                    ),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              valueOrDefault<String>(
                                widget!.title,
                                '[title]',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context)
                                        .textPrimary,
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                    lineHeight: 1.5,
                                  ),
                            ),
                            Text(
                              valueOrDefault<String>(
                                functions.capitalizeText(widget!.subtext!),
                                'The heart beats about 2.5 billion tim…',
                              ).maybeHandleOverflow(
                                maxChars: 37,
                                replacement: '…',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'SF Pro Display',
                                    package:
                                        'whitelableapp_components_library_zjscap',
                                    color: FlutterFlowTheme.of(context)
                                        .textSecondary,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ].divide(SizedBox(width: 8.0)),
                ),
              ),
              widget!.trailingIcon!,
            ],
          ),
        ),
      ),
    );
  }
}
