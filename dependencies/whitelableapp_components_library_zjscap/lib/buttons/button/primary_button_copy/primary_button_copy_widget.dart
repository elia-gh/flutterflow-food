import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'primary_button_copy_model.dart';
export 'primary_button_copy_model.dart';

class PrimaryButtonCopyWidget extends StatefulWidget {
  const PrimaryButtonCopyWidget({
    super.key,
    this.buttonWidth,
    this.buttonHeight,
    this.buttonName,
    this.isDisabled,
    int? buttonFontSize,
    this.onTap,
  }) : this.buttonFontSize = buttonFontSize ?? 16;

  final double? buttonWidth;
  final double? buttonHeight;
  final String? buttonName;
  final bool? isDisabled;
  final int buttonFontSize;
  final Future Function()? onTap;

  @override
  State<PrimaryButtonCopyWidget> createState() =>
      _PrimaryButtonCopyWidgetState();
}

class _PrimaryButtonCopyWidgetState extends State<PrimaryButtonCopyWidget> {
  late PrimaryButtonCopyModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PrimaryButtonCopyModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: valueOrDefault<double>(
        widget!.isDisabled! ? 0.5 : 1.0,
        1.0,
      ),
      child: Container(
        width: widget!.buttonWidth,
        height: widget!.buttonHeight,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              blurRadius: 2.0,
              color: Color(0x4DFFFFFF),
              offset: Offset(1.0, 0.0),
            )
          ],
          borderRadius: BorderRadius.circular(100.0),
          border: Border.all(
            color: FlutterFlowTheme.of(context).strokeSecondary,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(5.0, 5.0, 5.0, 5.0),
                child: Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 4.0,
                        color: Color(0xB3C1D0D7),
                        offset: Offset(
                          2.0,
                          2.0,
                        ),
                      )
                    ],
                    gradient: LinearGradient(
                      colors: [Color(0xFF6DAAFB), Color(0xFF068BEE)],
                      stops: [0.0, 1.0],
                      begin: AlignmentDirectional(0.0, 1.0),
                      end: AlignmentDirectional(0, -1.0),
                    ),
                    borderRadius: BorderRadius.circular(58.0),
                  ),
                  child: FFButtonWidget(
                    onPressed: widget!.isDisabled!
                        ? null
                        : () async {
                            await widget.onTap?.call();
                          },
                    text: widget!.buttonName!,
                    options: FFButtonOptions(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: Colors.transparent,
                      textStyle: FlutterFlowTheme.of(context)
                          .labelLarge
                          .override(
                            fontFamily: 'SF Pro Display',
                            package: 'whitelableapp_components_library_zjscap',
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            fontSize: valueOrDefault<double>(
                              widget!.buttonFontSize.toDouble(),
                              14.0,
                            ),
                            letterSpacing: 0.0,
                          ),
                      elevation: 0.0,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
