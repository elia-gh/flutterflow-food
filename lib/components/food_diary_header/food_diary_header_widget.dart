import '/flutter_flow/flutter_flow_util.dart';
import 'package:whitelableapp_components_library_zjscap/buttons/button_round/secondary_button_round/secondary_button_round_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'food_diary_header_model.dart';
export 'food_diary_header_model.dart';

class FoodDiaryHeaderWidget extends StatefulWidget {
  const FoodDiaryHeaderWidget({
    super.key,
    required this.title,
    this.onBack,
    required this.desc,
    this.onRight,
    this.onLeft,
  });

  final String? title;
  final Future Function()? onBack;
  final String? desc;
  final Future Function()? onRight;
  final Future Function()? onLeft;

  @override
  State<FoodDiaryHeaderWidget> createState() => _FoodDiaryHeaderWidgetState();
}

class _FoodDiaryHeaderWidgetState extends State<FoodDiaryHeaderWidget> {
  late FoodDiaryHeaderModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodDiaryHeaderModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 50.0,
              height: 50.0,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
              ),
              child: whitelableapp_components_library_zjscap_util.wrapWithModel(
                model: _model.secondaryButtonRoundModel1,
                updateCallback: () => safeSetState(() {}),
                child: whitelableapp_components_library_zjscap
                    .SecondaryButtonRoundWidget(
                  buttonWidth: 50.0,
                  buttonHeight: 50.0,
                  isDisabled: false,
                  buttonBorderColor: FlutterFlowTheme.of(context).grey200,
                  icon: Icon(
                    Icons.arrow_back_ios_rounded,
                    color: FlutterFlowTheme.of(context).iconPrimary,
                    size: 16.0,
                  ),
                  onTap: () async {
                    await widget.onBack?.call();
                  },
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(4.0, 0.0, 4.0, 0.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.asset(
                  'assets/images/AiBubble.png',
                  width: 40.0,
                  height: 40.0,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'From  ',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'SF Pro Display',
                                    color: Color(0xFFB6BCD3),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                  ),
                        ),
                        Expanded(
                          child: GradientText(
                            valueOrDefault<String>(
                              widget.title,
                              'AI  Analysis',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                ),
                            colors: [Color(0xFFAF4DBC), Color(0xFFFFBC48)],
                            gradientDirection: GradientDirection.ltr,
                            gradientType: GradientType.linear,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      valueOrDefault<String>(
                        widget.desc,
                        'description',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            fontSize: 16.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.normal,
                          ),
                    ),
                  ].divide(SizedBox(height: 4.0)),
                ),
              ),
            ),
            Container(
              width: 50.0,
              height: 50.0,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
              ),
              child: whitelableapp_components_library_zjscap_util.wrapWithModel(
                model: _model.secondaryButtonRoundModel2,
                updateCallback: () => safeSetState(() {}),
                child: whitelableapp_components_library_zjscap
                    .SecondaryButtonRoundWidget(
                  buttonWidth: 50.0,
                  buttonHeight: 50.0,
                  isDisabled: false,
                  buttonBorderColor: FlutterFlowTheme.of(context).grey200,
                  icon: FaIcon(
                    FontAwesomeIcons.chartPie,
                    color: FlutterFlowTheme.of(context).iconPrimary,
                    size: 16.0,
                  ),
                  onTap: () async {
                    await widget.onLeft?.call();
                  },
                ),
              ),
            ),
            Container(
              width: 50.0,
              height: 50.0,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
              ),
              child: whitelableapp_components_library_zjscap_util.wrapWithModel(
                model: _model.secondaryButtonRoundModel3,
                updateCallback: () => safeSetState(() {}),
                child: whitelableapp_components_library_zjscap
                    .SecondaryButtonRoundWidget(
                  buttonWidth: 50.0,
                  buttonHeight: 50.0,
                  isDisabled: false,
                  buttonBorderColor: FlutterFlowTheme.of(context).grey200,
                  icon: FaIcon(
                    FontAwesomeIcons.slidersH,
                    color: FlutterFlowTheme.of(context).iconPrimary,
                    size: 17.0,
                  ),
                  onTap: () async {
                    await widget.onRight?.call();
                  },
                ),
              ),
            ),
          ].divide(SizedBox(width: 4.0)),
        ),
      ].divide(SizedBox(height: 24.0)),
    );
  }
}
