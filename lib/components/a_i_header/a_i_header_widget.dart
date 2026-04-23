import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'a_i_header_model.dart';
export 'a_i_header_model.dart';

class AIHeaderWidget extends StatefulWidget {
  const AIHeaderWidget({
    super.key,
    required this.title,
    this.onBack,
    bool? noBack,
    required this.desc,
    double? descFontSize,
    this.titleFontSize,
  })  : this.noBack = noBack ?? false,
        this.descFontSize = descFontSize ?? 16.0;

  final String? title;
  final Future Function()? onBack;
  final bool noBack;
  final String? desc;
  final double descFontSize;
  final double? titleFontSize;

  @override
  State<AIHeaderWidget> createState() => _AIHeaderWidgetState();
}

class _AIHeaderWidgetState extends State<AIHeaderWidget> {
  late AIHeaderModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AIHeaderModel());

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
                            valueOrDefault<String>(
                              widget.title,
                              'Precision Chronobiology AI',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'SF Pro Display',
                                  fontSize: valueOrDefault<double>(
                                    widget.titleFontSize,
                                    14.0,
                                  ),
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
                        '12:04pm. It’s best to Avoid Snacking right now',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'SF Pro Display',
                            fontSize: valueOrDefault<double>(
                              widget.descFontSize,
                              16.0,
                            ),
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
