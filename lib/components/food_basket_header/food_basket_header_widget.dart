import '/flutter_flow/flutter_flow_util.dart';
import 'package:whitelableapp_components_library_zjscap/buttons/icon_button/icon_button_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'food_basket_header_model.dart';
export 'food_basket_header_model.dart';

class FoodBasketHeaderWidget extends StatefulWidget {
  const FoodBasketHeaderWidget({
    super.key,
    required this.title,
    required this.desc,
    required this.onTapBack,
    this.onLeftIconTap,
    this.onRightIconTap,
  });

  final String? title;
  final String? desc;
  final Future Function()? onTapBack;
  final Future Function()? onLeftIconTap;
  final Future Function()? onRightIconTap;

  @override
  State<FoodBasketHeaderWidget> createState() => _FoodBasketHeaderWidgetState();
}

class _FoodBasketHeaderWidgetState extends State<FoodBasketHeaderWidget> {
  late FoodBasketHeaderModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodBasketHeaderModel());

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
                model: _model.backButtonModel,
                updateCallback: () => safeSetState(() {}),
                child: whitelableapp_components_library_zjscap.IconButtonWidget(
                  buttonDiameter: 50.0,
                  borderColor: FlutterFlowTheme.of(context).strokeSecondary,
                  innerPadding: 4.0,
                  buttonColor:
                      FlutterFlowTheme.of(context).buttonSecondaryDefault,
                  isGradient: true,
                  buttonIcon: Icon(
                    Icons.arrow_back_ios_rounded,
                    color: FlutterFlowTheme.of(context).iconPrimary,
                    size: 16.0,
                  ),
                  gradientColor1:
                      FlutterFlowTheme.of(context).buttonSecondaryDefault,
                  gradientColor2:
                      FlutterFlowTheme.of(context).buttonSecondaryDefault,
                  isDisabled: false,
                  gradientAngleDegrees: 270.0,
                  onTapAction: () async {
                    await widget.onTapBack?.call();
                  },
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(4.0, 0.0, 4.0, 0.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.asset(
                  Theme.of(context).brightness == Brightness.dark
                      ? 'assets/images/AI_Bubble.png'
                      : 'assets/images/3bf328e5d8e80be3c7aa2b6ad8e251784b97be78.png',
                  width: valueOrDefault<double>(
                    Theme.of(context).brightness == Brightness.light
                        ? 40.0
                        : 60.0,
                    40.0,
                  ),
                  height: valueOrDefault<double>(
                    Theme.of(context).brightness == Brightness.light
                        ? 40.0
                        : 60.0,
                    40.0,
                  ),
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
                              'Nutrition AI',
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
                        'Shopping List',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            color: FlutterFlowTheme.of(context).textPrimary,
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
                model: _model.onleftButtonModel,
                updateCallback: () => safeSetState(() {}),
                child: whitelableapp_components_library_zjscap.IconButtonWidget(
                  buttonDiameter: 50.0,
                  borderColor: FlutterFlowTheme.of(context).strokeSecondary,
                  innerPadding: 4.0,
                  buttonColor:
                      FlutterFlowTheme.of(context).buttonSecondaryDefault,
                  isGradient: true,
                  buttonIcon: FaIcon(
                    FontAwesomeIcons.slidersH,
                    color: FlutterFlowTheme.of(context).iconPrimary,
                    size: 16.0,
                  ),
                  gradientColor1:
                      FlutterFlowTheme.of(context).buttonSecondaryDefault,
                  gradientColor2:
                      FlutterFlowTheme.of(context).buttonSecondaryDefault,
                  isDisabled: false,
                  gradientAngleDegrees: 270.0,
                  onTapAction: () async {
                    await widget.onLeftIconTap?.call();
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
                model: _model.onrightButtonModel,
                updateCallback: () => safeSetState(() {}),
                child: whitelableapp_components_library_zjscap.IconButtonWidget(
                  buttonDiameter: 50.0,
                  borderColor: FlutterFlowTheme.of(context).strokeSecondary,
                  innerPadding: 4.0,
                  buttonColor:
                      FlutterFlowTheme.of(context).buttonSecondaryDefault,
                  isGradient: true,
                  buttonIcon: Icon(
                    Icons.add,
                    color: FlutterFlowTheme.of(context).iconPrimary,
                    size: 16.0,
                  ),
                  gradientColor1:
                      FlutterFlowTheme.of(context).buttonSecondaryDefault,
                  gradientColor2:
                      FlutterFlowTheme.of(context).buttonSecondaryDefault,
                  isDisabled: false,
                  gradientAngleDegrees: 270.0,
                  onTapAction: () async {
                    await widget.onRightIconTap?.call();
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
