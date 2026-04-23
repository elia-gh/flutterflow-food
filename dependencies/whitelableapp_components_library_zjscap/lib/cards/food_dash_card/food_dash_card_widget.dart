import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'food_dash_card_model.dart';
export 'food_dash_card_model.dart';

class FoodDashCardWidget extends StatefulWidget {
  const FoodDashCardWidget({
    super.key,
    this.title,
    this.percentage,
    this.status,
    this.borderColor,
    this.containerColor1,
    this.containerColor2,
    bool? showTrailingIcon,
    bool? showLeadingButtonIcon,
    this.buttonBorderColor,
    this.leadingButtonIcon,
    this.buttonGradientColor1,
    this.buttonGradientColor2,
    this.trailingIcon,
  })  : this.showTrailingIcon = showTrailingIcon ?? false,
        this.showLeadingButtonIcon = showLeadingButtonIcon ?? false;

  final String? title;
  final String? percentage;
  final String? status;
  final Color? borderColor;
  final Color? containerColor1;
  final Color? containerColor2;
  final bool showTrailingIcon;
  final bool showLeadingButtonIcon;
  final Color? buttonBorderColor;
  final Widget? leadingButtonIcon;
  final Color? buttonGradientColor1;
  final Color? buttonGradientColor2;
  final Widget? trailingIcon;

  @override
  State<FoodDashCardWidget> createState() => _FoodDashCardWidgetState();
}

class _FoodDashCardWidgetState extends State<FoodDashCardWidget> {
  late FoodDashCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodDashCardModel());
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
            valueOrDefault<Color>(
              widget!.containerColor1,
              FlutterFlowTheme.of(context).trackDashboardCardGradient1,
            ),
            valueOrDefault<Color>(
              widget!.containerColor2,
              FlutterFlowTheme.of(context).trackDashboardCardGradient2,
            )
          ],
          stops: [0.0, 1.0],
          begin: AlignmentDirectional(-1.0, 0.0),
          end: AlignmentDirectional(1.0, 0),
        ),
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: valueOrDefault<Color>(
            widget!.borderColor,
            FlutterFlowTheme.of(context).strokePrimary,
          ),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (widget!.showLeadingButtonIcon)
                  Container(
                    width: 40.0,
                    height: 40.0,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: valueOrDefault<Color>(
                          widget!.buttonBorderColor,
                          FlutterFlowTheme.of(context).strokeButtonSecondary,
                        ),
                        width: 1.0,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(4.0),
                      child: Container(
                        width: 24.0,
                        height: 24.0,
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 8.0,
                              color: Color(0x26FFFFFF),
                              offset: Offset(
                                -2.0,
                                -2.0,
                              ),
                              spreadRadius: 0.0,
                            )
                          ],
                          gradient: LinearGradient(
                            colors: [
                              valueOrDefault<Color>(
                                widget!.buttonGradientColor1,
                                FlutterFlowTheme.of(context)
                                    .foodBgGradientPopupTop,
                              ),
                              valueOrDefault<Color>(
                                widget!.buttonGradientColor2,
                                FlutterFlowTheme.of(context)
                                    .foodBgGradientPopupBottom,
                              )
                            ],
                            stops: [0.0, 1.0],
                            begin: AlignmentDirectional(0.0, -1.0),
                            end: AlignmentDirectional(0, 1.0),
                          ),
                          shape: BoxShape.circle,
                        ),
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: widget!.leadingButtonIcon!,
                      ),
                    ),
                  ),
                Expanded(
                  child: Text(
                    valueOrDefault<String>(
                      widget!.title,
                      '[title]',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SF Pro Display',
                          package: 'whitelableapp_components_library_zjscap',
                          fontSize: 16.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.normal,
                          lineHeight: 1.5,
                        ),
                  ),
                ),
                widget!.trailingIcon!,
              ].divide(SizedBox(width: 8.0)),
            ),
          ].divide(SizedBox(height: 12.0)),
        ),
      ),
    );
  }
}
