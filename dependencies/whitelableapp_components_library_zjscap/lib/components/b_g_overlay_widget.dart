import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'b_g_overlay_model.dart';
export 'b_g_overlay_model.dart';

class BGOverlayWidget extends StatefulWidget {
  const BGOverlayWidget({super.key});

  @override
  State<BGOverlayWidget> createState() => _BGOverlayWidgetState();
}

class _BGOverlayWidgetState extends State<BGOverlayWidget> {
  late BGOverlayModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BGOverlayModel());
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
      height: double.infinity,
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      child: Builder(
        builder: (context) {
          if (Theme.of(context).brightness == Brightness.light) {
            return Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 40.0, 0.0, 40.0),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(0.0),
                    child: Image.asset(
                      'packages/whitelableapp_components_library_zjscap/assets/images/Bg_top.png',
                      width: double.infinity,
                      fit: BoxFit.contain,
                    ),
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(0.0),
                    child: Image.asset(
                      'packages/whitelableapp_components_library_zjscap/assets/images/Bg_bottom.png',
                      width: double.infinity,
                      fit: BoxFit.contain,
                    ),
                  ),
                ],
              ),
            );
          } else {
            return Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Opacity(
                  opacity: 0.05,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: Image.asset(
                      'packages/whitelableapp_components_library_zjscap/assets/images/bg_overlay.png',
                      height: MediaQuery.sizeOf(context).height * 0.7,
                      fit: BoxFit.cover,
                      alignment: Alignment(0.0, 0.0),
                    ),
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }
}
