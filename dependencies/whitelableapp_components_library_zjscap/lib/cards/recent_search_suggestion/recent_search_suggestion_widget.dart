import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'recent_search_suggestion_model.dart';
export 'recent_search_suggestion_model.dart';

class RecentSearchSuggestionWidget extends StatefulWidget {
  const RecentSearchSuggestionWidget({
    super.key,
    String? labelText,
    this.onTap,
    this.leadingIcon,
    this.trailingIcon,
    this.labelTextColor,
    this.labelTextSize,
    this.buttonDiameter,
    this.buttonInnerPadding,
  }) : this.labelText = labelText ?? 'label text';

  final String labelText;
  final Future Function()? onTap;

  /// Icon displayed to the left of the label text (e.g.
  ///
  /// clock icon )
  final Widget? leadingIcon;

  /// right-side icon for actions
  final Widget? trailingIcon;

  final Color? labelTextColor;
  final double? labelTextSize;
  final double? buttonDiameter;
  final double? buttonInnerPadding;

  @override
  State<RecentSearchSuggestionWidget> createState() =>
      _RecentSearchSuggestionWidgetState();
}

class _RecentSearchSuggestionWidgetState
    extends State<RecentSearchSuggestionWidget> {
  late RecentSearchSuggestionModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RecentSearchSuggestionModel());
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
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  width: MediaQuery.sizeOf(context).width * 0.85,
                  height: 40.0,
                  decoration: BoxDecoration(),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      wrapWithModel(
                        model: _model.iconButtonModel,
                        updateCallback: () => safeSetState(() {}),
                        child: IconButtonWidget(
                          buttonDiameter: valueOrDefault<double>(
                            widget!.buttonDiameter,
                            28.0,
                          ),
                          borderColor: FlutterFlowTheme.of(context)
                              .strokeButtonSecondary,
                          innerPadding: valueOrDefault<double>(
                            widget!.buttonInnerPadding,
                            1.0,
                          ),
                          isGradient: true,
                          buttonIcon: Icon(
                            Icons.history,
                            color: FlutterFlowTheme.of(context).iconSecondary,
                            size: 12.0,
                          ),
                          gradientColor1:
                              FlutterFlowTheme.of(context).bGPopupGradientTop,
                          gradientColor2: FlutterFlowTheme.of(context)
                              .bGPopupGradientBottom,
                          isDisabled: false,
                          gradientAngleDegrees: 270.0,
                          buttonColor:
                              FlutterFlowTheme.of(context).buttonSecondary,
                          buttonGradientColorLeft:
                              FlutterFlowTheme.of(context).bGPopupGradientTop,
                          buttonGradientColorRight: FlutterFlowTheme.of(context)
                              .bGPopupGradientBottom,
                          borderWidth: 0.47,
                          onTapAction: () async {},
                        ),
                      ),
                      Text(
                        valueOrDefault<String>(
                          widget!.labelText,
                          'Label Text',
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'SF Pro Display',
                              package:
                                  'whitelableapp_components_library_zjscap',
                              color: valueOrDefault<Color>(
                                widget!.labelTextColor,
                                FlutterFlowTheme.of(context).textPrimary,
                              ),
                              fontSize: valueOrDefault<double>(
                                widget!.labelTextSize,
                                14.0,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.normal,
                            ),
                      ),
                    ].divide(SizedBox(width: 8.0)),
                  ),
                ),
              ),
              Container(
                width: MediaQuery.sizeOf(context).width * 0.1,
                decoration: BoxDecoration(),
                child: widget!.trailingIcon!,
              ),
            ],
          ),
        ),
        Divider(
          thickness: 1.0,
          color: FlutterFlowTheme.of(context).strokeTertiary,
        ),
      ].divide(SizedBox(height: 5.0)),
    );
  }
}
