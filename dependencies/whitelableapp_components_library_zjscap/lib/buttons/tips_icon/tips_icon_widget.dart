import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'tips_icon_model.dart';
export 'tips_icon_model.dart';

class TipsIconWidget extends StatefulWidget {
  const TipsIconWidget({
    super.key,
    this.icon,
    this.diameter,
  });

  final Widget? icon;
  final double? diameter;

  @override
  State<TipsIconWidget> createState() => _TipsIconWidgetState();
}

class _TipsIconWidgetState extends State<TipsIconWidget> {
  late TipsIconModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TipsIconModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: valueOrDefault<double>(
        widget!.diameter,
        34.0,
      ),
      height: valueOrDefault<double>(
        widget!.diameter,
        34.0,
      ),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: FlutterFlowTheme.of(context).strokeTertiary,
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(5.0),
        child: Container(
          width: 24.0,
          height: 24.0,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            boxShadow: [
              BoxShadow(
                blurRadius: 4.0,
                color: Color(0xB2DAE5ED),
                offset: Offset(
                  2.0,
                  2.0,
                ),
              )
            ],
            shape: BoxShape.circle,
          ),
          child: widget!.icon!,
        ),
      ),
    );
  }
}
