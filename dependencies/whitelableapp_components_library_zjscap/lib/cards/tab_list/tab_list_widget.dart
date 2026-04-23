import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'tab_list_model.dart';
export 'tab_list_model.dart';

class TabListWidget extends StatefulWidget {
  const TabListWidget({
    super.key,
    this.icon,
    this.label,
    Color? labelcolor,
    Color? containerbgcolor,
    Color? containerbordercolor,
    this.rightIcon,
    this.labelSize,
    this.containerDiameter,
    this.borderDiameter,
    this.px,
    this.py,
    bool? isIcon,
    this.imageWidth,
    this.imageHeight,
    this.imageUrl,
  })  : this.labelcolor = labelcolor ?? const Color(0xFF182248),
        this.containerbgcolor = containerbgcolor ?? Colors.white,
        this.containerbordercolor =
            containerbordercolor ?? const Color(0x4DFFFFFF),
        this.isIcon = isIcon ?? true;

  final Widget? icon;
  final String? label;
  final Color labelcolor;
  final Color containerbgcolor;
  final Color containerbordercolor;
  final Widget? rightIcon;
  final double? labelSize;
  final double? containerDiameter;
  final double? borderDiameter;
  final double? px;
  final double? py;
  final bool isIcon;
  final double? imageWidth;
  final double? imageHeight;
  final String? imageUrl;

  @override
  State<TabListWidget> createState() => _TabListWidgetState();
}

class _TabListWidgetState extends State<TabListWidget> {
  late TabListModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TabListModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
          valueOrDefault<double>(
            widget!.px,
            0.0,
          ),
          valueOrDefault<double>(
            widget!.py,
            0.0,
          ),
          valueOrDefault<double>(
            widget!.px,
            0.0,
          ),
          valueOrDefault<double>(
            widget!.py,
            0.0,
          )),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: widget!.borderDiameter,
            height: widget!.borderDiameter,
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
                width: widget!.containerDiameter,
                height: widget!.containerDiameter,
                decoration: BoxDecoration(
                  color: widget!.containerbgcolor,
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
                child: Builder(
                  builder: (context) {
                    if (widget!.isIcon) {
                      return Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: widget!.icon!,
                      );
                    } else {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(0.0),
                        child: Image.network(
                          widget!.imageUrl!,
                          width: valueOrDefault<double>(
                            widget!.imageWidth,
                            16.0,
                          ),
                          height: valueOrDefault<double>(
                            widget!.imageHeight,
                            16.0,
                          ),
                          fit: BoxFit.cover,
                        ),
                      );
                    }
                  },
                ),
              ),
            ),
          ),
          Expanded(
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  valueOrDefault<String>(
                    widget!.label,
                    'Useful Tips',
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'SF Pro Display',
                        package: 'whitelableapp_components_library_zjscap',
                        color: valueOrDefault<Color>(
                          widget!.labelcolor,
                          FlutterFlowTheme.of(context).textPrimary,
                        ),
                        fontSize: widget!.labelSize,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.normal,
                      ),
                ),
                widget!.rightIcon!,
              ],
            ),
          ),
        ].divide(SizedBox(width: 8.0)),
      ),
    );
  }
}
