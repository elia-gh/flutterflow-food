import '/buttons/button_round/default_button_round_white/default_button_round_white_widget.dart';
import '/buttons/icon_button/icon_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'breathwork_card_model.dart';
export 'breathwork_card_model.dart';

class BreathworkCardWidget extends StatefulWidget {
  const BreathworkCardWidget({
    super.key,
    required this.containerBGColor,
    required this.containerBorderColor,
    required this.image,
    required this.buttonDiameter,
    required this.buttonHeight,
    required this.isButtonDisabled,
    required this.buttonBorderColor,
    required this.buttonOnTap,
    required this.buttonIcon,
    required this.cardTitle,
    required this.cardTime,
    required this.cardText,
  });

  final Color? containerBGColor;
  final Color? containerBorderColor;
  final String? image;
  final double? buttonDiameter;
  final double? buttonHeight;
  final bool? isButtonDisabled;
  final Color? buttonBorderColor;
  final Future Function()? buttonOnTap;
  final Widget? buttonIcon;
  final String? cardTitle;
  final String? cardTime;
  final String? cardText;

  @override
  State<BreathworkCardWidget> createState() => _BreathworkCardWidgetState();
}

class _BreathworkCardWidgetState extends State<BreathworkCardWidget> {
  late BreathworkCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BreathworkCardModel());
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
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokeCardPrimary,
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              alignment: AlignmentDirectional(-1.0, 1.0),
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.network(
                    widget!.image!,
                    width: double.infinity,
                    height: 168.0,
                    fit: BoxFit.cover,
                  ),
                ),
                if (false)
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 0.0, 15.0),
                    child: wrapWithModel(
                      model: _model.defaultButtonRoundWhiteModel,
                      updateCallback: () => safeSetState(() {}),
                      child: DefaultButtonRoundWhiteWidget(
                        buttonDiameter: widget!.buttonDiameter,
                        buttonHeight: widget!.buttonHeight,
                        isDisabled: widget!.isButtonDisabled,
                        buttonBorderColor: widget!.buttonBorderColor,
                        icon: widget!.buttonIcon!,
                        onTap: () async {
                          await widget.buttonOnTap?.call();
                        },
                      ),
                    ),
                  ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 0.0, 15.0),
                  child: wrapWithModel(
                    model: _model.iconButtonModel,
                    updateCallback: () => safeSetState(() {}),
                    child: IconButtonWidget(
                      buttonDiameter: widget!.buttonDiameter,
                      borderColor:
                          FlutterFlowTheme.of(context).strokeButtonSecondary,
                      isGradient: false,
                      buttonIcon: widget!.buttonIcon,
                      isDisabled: widget!.isButtonDisabled,
                      buttonColor: FlutterFlowTheme.of(context).buttonSecondary,
                      onTapAction: () async {
                        await widget.buttonOnTap?.call();
                      },
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  valueOrDefault<String>(
                    widget!.cardTitle,
                    'Today\'s Breathwork',
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w500,
                      ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    FaIcon(
                      FontAwesomeIcons.clock,
                      color: FlutterFlowTheme.of(context).iconSecondary,
                      size: 16.0,
                    ),
                    Text(
                      valueOrDefault<String>(
                        widget!.cardTime,
                        '12.00 AM',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: FlutterFlowTheme.of(context).textSecondary,
                            letterSpacing: 0.0,
                          ),
                    ),
                  ].divide(SizedBox(width: 4.0)),
                ),
              ],
            ),
            Container(
              width: double.infinity,
              height: 1.0,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).strokeSecondary,
              ),
            ),
            Align(
              alignment: AlignmentDirectional(-1.0, 0.0),
              child: Text(
                valueOrDefault<String>(
                  widget!.cardText,
                  'Hi Melanie! Today is all about fueling your body and mind. What you consume becomes the building blocks of your body so the better your...',
                ).maybeHandleOverflow(
                  maxChars: 135,
                  replacement: '…',
                ),
                textAlign: TextAlign.justify,
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: FlutterFlowTheme.of(context).secondaryText,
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
