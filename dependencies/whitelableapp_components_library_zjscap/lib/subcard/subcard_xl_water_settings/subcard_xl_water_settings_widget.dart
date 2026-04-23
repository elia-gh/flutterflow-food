import '/buttons/button/primary_button/primary_button_widget.dart';
import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'subcard_xl_water_settings_model.dart';
export 'subcard_xl_water_settings_model.dart';

class SubcardXlWaterSettingsWidget extends StatefulWidget {
  const SubcardXlWaterSettingsWidget({
    super.key,
    required this.currentAmount,
    required this.totalAmount,
    this.waterSettingsAction,
    this.addWaterAction,
  });

  final String? currentAmount;
  final String? totalAmount;
  final Future Function()? waterSettingsAction;
  final Future Function()? addWaterAction;

  @override
  State<SubcardXlWaterSettingsWidget> createState() =>
      _SubcardXlWaterSettingsWidgetState();
}

class _SubcardXlWaterSettingsWidgetState
    extends State<SubcardXlWaterSettingsWidget> {
  late SubcardXlWaterSettingsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SubcardXlWaterSettingsModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: MediaQuery.sizeOf(context).width * 1.0,
          height: 60.0,
          decoration: BoxDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                valueOrDefault<String>(
                  widget!.currentAmount,
                  'Total Water Amount',
                ),
                textAlign: TextAlign.start,
                style: FlutterFlowTheme.of(context).headlineLarge.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: FlutterFlowTheme.of(context).textPrimary,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.normal,
                    ),
              ),
              Text(
                valueOrDefault<String>(
                  widget!.totalAmount,
                  'Total Water Amount',
                ),
                style: FlutterFlowTheme.of(context).labelMedium.override(
                      fontFamily: 'SF Pro Display',
                      package: 'whitelableapp_components_library_zjscap',
                      color: FlutterFlowTheme.of(context).textTertiary,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w300,
                    ),
              ),
            ],
          ),
        ),
        Container(
          width: MediaQuery.sizeOf(context).width * 1.0,
          height: 200.0,
          decoration: BoxDecoration(),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Image.asset(
              Theme.of(context).brightness == Brightness.dark
                  ? 'packages/whitelableapp_components_library_zjscap/assets/images/water_settings_dark__mode.png'
                  : 'packages/whitelableapp_components_library_zjscap/assets/images/water_settings_light__mode.png',
              width: MediaQuery.sizeOf(context).width * 1.0,
              height: MediaQuery.sizeOf(context).height * 1.0,
              fit: BoxFit.contain,
            ),
          ),
        ),
        Align(
          alignment: AlignmentDirectional(0.0, 0.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              wrapWithModel(
                model: _model.secondaryButtonModel,
                updateCallback: () => safeSetState(() {}),
                child: SecondaryButtonWidget(
                  buttonName: 'Water Settings',
                  isDisabled: false,
                  buttonFontSize: 16.0,
                  buttonWidth: 140.0,
                  buttonHeight: 44.0,
                  hasIcon: false,
                  buttonColor:
                      FlutterFlowTheme.of(context).buttonSecondaryDefault,
                  borderColor:
                      FlutterFlowTheme.of(context).strokeButtonSecondary,
                  onTap: () async {
                    await widget.waterSettingsAction?.call();
                  },
                ),
              ),
              wrapWithModel(
                model: _model.primaryButtonModel,
                updateCallback: () => safeSetState(() {}),
                child: PrimaryButtonWidget(
                  buttonWidth: 140.0,
                  buttonHeight: 44.0,
                  buttonName: 'Add Water',
                  isDisabled: false,
                  buttonFontSize: 16.0,
                  borderColor:
                      FlutterFlowTheme.of(context).strokeButtonSecondary,
                  buttonGradientColor1:
                      FlutterFlowTheme.of(context).buttonPrimaryDefault2,
                  buttonGradientColor2:
                      FlutterFlowTheme.of(context).buttonPrimaryDefault,
                  onTap: () async {
                    await widget.addWaterAction?.call();
                  },
                ),
              ),
            ].divide(SizedBox(width: 10.0)),
          ),
        ),
      ].divide(SizedBox(height: 8.0)),
    );
  }
}
