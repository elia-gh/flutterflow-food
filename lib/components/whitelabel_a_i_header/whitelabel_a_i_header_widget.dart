import '/components/a_i_header/a_i_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:whitelableapp_components_library_zjscap/buttons/button_round/secondary_button_round/secondary_button_round_widget.dart'
    as whitelableapp_components_library_zjscap;
import 'package:whitelableapp_components_library_zjscap/flutter_flow/flutter_flow_util.dart'
    as whitelableapp_components_library_zjscap_util
    show wrapWithModel, createModel, FlutterFlowDynamicModels;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'whitelabel_a_i_header_model.dart';
export 'whitelabel_a_i_header_model.dart';

class WhitelabelAIHeaderWidget extends StatefulWidget {
  const WhitelabelAIHeaderWidget({
    super.key,
    this.onTapNavigateBack,
    this.description,
    this.title,
    this.firstRightButtonIcon,
    this.secondRightButtonIcon,
    bool? isFirstRightButtonVisible,
    bool? isSecondRightButtonVisible,
    this.firstRightButtonAction,
    this.secondRightButtonAction,
    bool? isBackIconVisible,
  })  : this.isFirstRightButtonVisible = isFirstRightButtonVisible ?? false,
        this.isSecondRightButtonVisible = isSecondRightButtonVisible ?? false,
        this.isBackIconVisible = isBackIconVisible ?? true;

  final Future Function()? onTapNavigateBack;
  final String? description;
  final String? title;
  final Widget? firstRightButtonIcon;
  final Widget? secondRightButtonIcon;
  final bool isFirstRightButtonVisible;
  final bool isSecondRightButtonVisible;
  final Future Function()? firstRightButtonAction;
  final Future Function()? secondRightButtonAction;
  final bool isBackIconVisible;

  @override
  State<WhitelabelAIHeaderWidget> createState() =>
      _WhitelabelAIHeaderWidgetState();
}

class _WhitelabelAIHeaderWidgetState extends State<WhitelabelAIHeaderWidget> {
  late WhitelabelAIHeaderModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WhitelabelAIHeaderModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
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
      children: [
        if (valueOrDefault<bool>(
          widget.isBackIconVisible,
          true,
        ))
          whitelableapp_components_library_zjscap_util.wrapWithModel(
            model: _model.secondaryButtonRoundModel1,
            updateCallback: () => safeSetState(() {}),
            child: whitelableapp_components_library_zjscap
                .SecondaryButtonRoundWidget(
              buttonWidth: 44.0,
              buttonHeight: 44.0,
              isDisabled: false,
              buttonBorderColor:
                  FlutterFlowTheme.of(context).strokeButtonSecondary,
              icon: Icon(
                Icons.arrow_back_ios_rounded,
                color: FlutterFlowTheme.of(context).iconPrimary,
                size: 16.0,
              ),
              innerCircleColor:
                  FlutterFlowTheme.of(context).buttonSecondaryDefault,
              padding: 4.0,
              innerCircleBorderColor:
                  FlutterFlowTheme.of(context).buttonSecondary,
              innerCircleShadow: Color(0x053A0C38),
              onTap: () async {
                await widget.onTapNavigateBack?.call();
              },
            ),
          ),
        Expanded(
          child: wrapWithModel(
            model: _model.aIHeaderModel,
            updateCallback: () => safeSetState(() {}),
            child: AIHeaderWidget(
              title: widget.title!,
              noBack: false,
              desc: widget.description!,
              onBack: () async {},
            ),
          ),
        ),
        if (valueOrDefault<bool>(
          widget.isFirstRightButtonVisible,
          false,
        ))
          whitelableapp_components_library_zjscap_util.wrapWithModel(
            model: _model.secondaryButtonRoundModel2,
            updateCallback: () => safeSetState(() {}),
            child: whitelableapp_components_library_zjscap
                .SecondaryButtonRoundWidget(
              buttonWidth: 44.0,
              buttonHeight: 44.0,
              isDisabled: false,
              buttonBorderColor:
                  FlutterFlowTheme.of(context).strokeButtonSecondary,
              icon: widget.firstRightButtonIcon!,
              innerCircleColor: FlutterFlowTheme.of(context).buttonSecondary,
              padding: 4.0,
              innerCircleBorderColor:
                  FlutterFlowTheme.of(context).buttonSecondary,
              innerCircleShadow: Color(0x053A0C38),
              onTap: () async {
                await widget.firstRightButtonAction?.call();
              },
            ),
          ),
        if (valueOrDefault<bool>(
          widget.isSecondRightButtonVisible,
          false,
        ))
          whitelableapp_components_library_zjscap_util.wrapWithModel(
            model: _model.secondaryButtonRoundModel3,
            updateCallback: () => safeSetState(() {}),
            child: whitelableapp_components_library_zjscap
                .SecondaryButtonRoundWidget(
              buttonWidth: 44.0,
              buttonHeight: 44.0,
              isDisabled: false,
              buttonBorderColor:
                  FlutterFlowTheme.of(context).strokeButtonSecondary,
              icon: widget.secondRightButtonIcon!,
              innerCircleColor: FlutterFlowTheme.of(context).buttonSecondary,
              padding: 4.0,
              innerCircleBorderColor:
                  FlutterFlowTheme.of(context).buttonSecondary,
              innerCircleShadow: Color(0x053A0C38),
              onTap: () async {
                await widget.secondRightButtonAction?.call();
              },
            ),
          ),
      ],
    );
  }
}
