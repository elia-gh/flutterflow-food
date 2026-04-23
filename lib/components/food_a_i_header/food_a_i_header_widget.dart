import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'food_a_i_header_model.dart';
export 'food_a_i_header_model.dart';

class FoodAIHeaderWidget extends StatefulWidget {
  const FoodAIHeaderWidget({super.key});

  @override
  State<FoodAIHeaderWidget> createState() => _FoodAIHeaderWidgetState();
}

class _FoodAIHeaderWidgetState extends State<FoodAIHeaderWidget> {
  late FoodAIHeaderModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FoodAIHeaderModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 10.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            children: [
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
                          ? 44.0
                          : 44.0,
                      40.0,
                    ),
                    height: valueOrDefault<double>(
                      Theme.of(context).brightness == Brightness.light
                          ? 44.0
                          : 44.0,
                      40.0,
                    ),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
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
                            'Food Nutrition AI',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  color:
                                      FlutterFlowTheme.of(context).textPrimary,
                                  fontSize: 14.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                ),
                            colors: [
                              FlutterFlowTheme.of(context).aITextGradientLeft,
                              FlutterFlowTheme.of(context).aITextGradientRight
                            ],
                            gradientDirection: GradientDirection.ltr,
                            gradientType: GradientType.linear,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '12:04 pm. Time to avoid snacks bro',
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
            ].divide(SizedBox(width: 4.0)),
          ),
        ].divide(SizedBox(height: 24.0)),
      ),
    );
  }
}
