import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'subcard_xs_action_selection_no_bg_model.dart';
export 'subcard_xs_action_selection_no_bg_model.dart';

class SubcardXsActionSelectionNoBgWidget extends StatefulWidget {
  const SubcardXsActionSelectionNoBgWidget({
    super.key,
    required this.subCardLabel1,
    required this.subCardLabel2,
    required this.subCardLabel3,
    required this.subCardLabel1Action,
    required this.subCardLabel2Action,
    required this.subCardLabel3Action,
    this.subCardLabel1Icon,
    this.subCardLabel2Icon,
    this.subCardLabel3Icon,
  });

  final String? subCardLabel1;
  final String? subCardLabel2;
  final String? subCardLabel3;
  final Future Function()? subCardLabel1Action;
  final Future Function()? subCardLabel2Action;
  final Future Function()? subCardLabel3Action;
  final Widget? subCardLabel1Icon;
  final Widget? subCardLabel2Icon;
  final Widget? subCardLabel3Icon;

  @override
  State<SubcardXsActionSelectionNoBgWidget> createState() =>
      _SubcardXsActionSelectionNoBgWidgetState();
}

class _SubcardXsActionSelectionNoBgWidgetState
    extends State<SubcardXsActionSelectionNoBgWidget> {
  late SubcardXsActionSelectionNoBgModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SubcardXsActionSelectionNoBgModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: InkWell(
              splashColor: Colors.transparent,
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () async {
                await widget.subCardLabel1Action?.call();
              },
              child: Container(
                width: MediaQuery.sizeOf(context).width * 0.333,
                height: 30.0,
                decoration: BoxDecoration(),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    widget!.subCardLabel1Icon!,
                    Text(
                      valueOrDefault<String>(
                        widget!.subCardLabel1,
                        'subcardLabel',
                      ),
                      style: FlutterFlowTheme.of(context).labelMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: FlutterFlowTheme.of(context).textPrimary,
                            fontSize: 12.0,
                            letterSpacing: 0.0,
                          ),
                    ),
                  ].divide(SizedBox(width: 9.0)),
                ),
              ),
            ),
          ),
          Expanded(
            child: InkWell(
              splashColor: Colors.transparent,
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () async {
                await widget.subCardLabel2Action?.call();
              },
              child: Container(
                width: MediaQuery.sizeOf(context).width * 0.333,
                height: 30.0,
                decoration: BoxDecoration(),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    widget!.subCardLabel2Icon!,
                    Text(
                      valueOrDefault<String>(
                        widget!.subCardLabel2,
                        'Card Label',
                      ),
                      style: FlutterFlowTheme.of(context).labelMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: FlutterFlowTheme.of(context).textPrimary,
                            fontSize: 12.0,
                            letterSpacing: 0.0,
                          ),
                    ),
                  ].divide(SizedBox(width: 8.0)),
                ),
              ),
            ),
          ),
          Expanded(
            child: InkWell(
              splashColor: Colors.transparent,
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () async {
                await widget.subCardLabel3Action?.call();
              },
              child: Container(
                width: MediaQuery.sizeOf(context).width * 0.333,
                height: 30.0,
                decoration: BoxDecoration(),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    widget!.subCardLabel3Icon!,
                    Text(
                      valueOrDefault<String>(
                        widget!.subCardLabel3,
                        'subcardLabel',
                      ),
                      style: FlutterFlowTheme.of(context).labelMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: FlutterFlowTheme.of(context).textPrimary,
                            fontSize: 12.0,
                            letterSpacing: 0.0,
                          ),
                    ),
                  ].divide(SizedBox(width: 8.0)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
