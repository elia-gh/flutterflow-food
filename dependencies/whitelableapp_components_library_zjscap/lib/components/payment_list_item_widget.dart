import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'payment_list_item_model.dart';
export 'payment_list_item_model.dart';

class PaymentListItemWidget extends StatefulWidget {
  const PaymentListItemWidget({
    super.key,
    this.text1,
    this.text2,
    this.text3,
  });

  final String? text1;
  final String? text2;
  final String? text3;

  @override
  State<PaymentListItemWidget> createState() => _PaymentListItemWidgetState();
}

class _PaymentListItemWidgetState extends State<PaymentListItemWidget> {
  late PaymentListItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PaymentListItemModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 12.0, 12.0),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            valueOrDefault<String>(
              widget!.text1,
              'Date',
            ),
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'SF Pro Display',
                  package: 'whitelableapp_components_library_zjscap',
                  color: FlutterFlowTheme.of(context).textPrimary,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w300,
                ),
          ),
          Text(
            valueOrDefault<String>(
              widget!.text2,
              'Method',
            ),
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'SF Pro Display',
                  package: 'whitelableapp_components_library_zjscap',
                  color: FlutterFlowTheme.of(context).textPrimary,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w300,
                ),
          ),
          Text(
            valueOrDefault<String>(
              widget!.text3,
              'Amount',
            ),
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'SF Pro Display',
                  package: 'whitelableapp_components_library_zjscap',
                  color: FlutterFlowTheme.of(context).textPrimary,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w300,
                ),
          ),
        ],
      ),
    );
  }
}
