import '/buttons/button/primary_button/primary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'input_label_bottomsheet_widget.dart' show InputLabelBottomsheetWidget;
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class InputLabelBottomsheetModel
    extends FlutterFlowModel<InputLabelBottomsheetWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Primary_button component.
  late PrimaryButtonModel primaryButtonModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {
    primaryButtonModel = createModel(context, () => PrimaryButtonModel());
  }

  @override
  void dispose() {
    primaryButtonModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
