import '/buttons/button_round/default_button_round_white/default_button_round_white_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'sets_model.dart';
export 'sets_model.dart';

class SetsWidget extends StatefulWidget {
  const SetsWidget({
    super.key,
    required this.labelText,
    this.typeOfValue,
    int? defaultValue,
  }) : this.defaultValue = defaultValue ?? 0;

  final String? labelText;
  final String? typeOfValue;
  final int defaultValue;

  @override
  State<SetsWidget> createState() => _SetsWidgetState();
}

class _SetsWidgetState extends State<SetsWidget> {
  late SetsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SetsModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.value = widget!.defaultValue;
      safeSetState(() {});
    });
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        wrapWithModel(
          model: _model.defaultButtonRoundWhiteModel1,
          updateCallback: () => safeSetState(() {}),
          child: DefaultButtonRoundWhiteWidget(
            buttonDiameter: 44.0,
            buttonHeight: 44.0,
            isDisabled: false,
            buttonBorderColor: FlutterFlowTheme.of(context).grey200,
            icon: FaIcon(
              FontAwesomeIcons.minus,
              color: FlutterFlowTheme.of(context).iconPrimary,
              size: 16.0,
            ),
            onTap: () async {
              _model.value = _model.value + -1;
              safeSetState(() {});
            },
          ),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              valueOrDefault<String>(
                widget!.labelText,
                'Label Text',
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    color: FlutterFlowTheme.of(context).textSecondary,
                    fontSize: 12.0,
                    letterSpacing: 0.0,
                  ),
            ),
            Text(
              valueOrDefault<String>(
                widget!.typeOfValue != null && widget!.typeOfValue != ''
                    ? '${_model.value.toString()}${widget!.typeOfValue}'
                    : _model.value.toString(),
                '0',
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'SF Pro Display',
                    package: 'whitelableapp_components_library_zjscap',
                    color: FlutterFlowTheme.of(context).textPrimary,
                    fontSize: 32.0,
                    letterSpacing: 0.0,
                  ),
            ),
          ].divide(SizedBox(height: 2.0)),
        ),
        wrapWithModel(
          model: _model.defaultButtonRoundWhiteModel2,
          updateCallback: () => safeSetState(() {}),
          child: DefaultButtonRoundWhiteWidget(
            buttonDiameter: 44.0,
            buttonHeight: 44.0,
            isDisabled: false,
            buttonBorderColor: FlutterFlowTheme.of(context).grey200,
            icon: Icon(
              Icons.add_rounded,
              color: FlutterFlowTheme.of(context).iconPrimary,
              size: 16.0,
            ),
            onTap: () async {
              _model.value = _model.value + 1;
              safeSetState(() {});
            },
          ),
        ),
      ],
    );
  }
}
