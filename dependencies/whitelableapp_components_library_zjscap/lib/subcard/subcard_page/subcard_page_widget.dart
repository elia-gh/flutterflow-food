import '/buttons/button/secondary_button/secondary_button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/subcard/subcard_xl_reps/subcard_xl_reps_widget.dart';
import 'dart:ui';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'subcard_page_model.dart';
export 'subcard_page_model.dart';

class SubcardPageWidget extends StatefulWidget {
  const SubcardPageWidget({super.key});

  static String routeName = 'SubcardPage';
  static String routePath = '/subcardPage';
  static void maybeSetRouteName(String? updatedRouteName) =>
      routeName = updatedRouteName ?? routeName;
  static void maybeSetRoutePath(String? updatedRoutePath) =>
      routePath = updatedRoutePath ?? routePath;

  @override
  State<SubcardPageWidget> createState() => _SubcardPageWidgetState();
}

class _SubcardPageWidgetState extends State<SubcardPageWidget> {
  late SubcardPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SubcardPageModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Container(
                    width: double.infinity,
                    height: 600.0,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Builder(
                          builder: (context) {
                            final dynamicItem = _model.items.toList();

                            return ListView.builder(
                              padding: EdgeInsets.zero,
                              primary: false,
                              shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              itemCount: dynamicItem.length,
                              itemBuilder: (context, dynamicItemIndex) {
                                final dynamicItemItem =
                                    dynamicItem[dynamicItemIndex];
                                return wrapWithModel(
                                  model: _model.subcardXlRepsModels.getModel(
                                    dynamicItemIndex.toString(),
                                    dynamicItemIndex,
                                  ),
                                  updateCallback: () => safeSetState(() {}),
                                  child: SubcardXlRepsWidget(
                                    key: Key(
                                      'Keyc9d_${dynamicItemIndex.toString()}',
                                    ),
                                    noOfSets: dynamicItemIndex,
                                    timer: '00:00',
                                    iconAction: () async {
                                      _model.removeFromItems(dynamicItemItem);
                                      safeSetState(() {});
                                    },
                                  ),
                                );
                              },
                            );
                          },
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 30.0, 0.0, 0.0),
                          child: wrapWithModel(
                            model: _model.secondaryButtonModel,
                            updateCallback: () => safeSetState(() {}),
                            child: SecondaryButtonWidget(
                              buttonName: 'Add new line',
                              isDisabled: false,
                              buttonFontSize: 16.0,
                              onTap: () async {
                                _model.addToItems('Test 2');
                                safeSetState(() {});
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ].divide(SizedBox(height: 20.0)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
