import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'image_square_model.dart';
export 'image_square_model.dart';

class ImageSquareWidget extends StatefulWidget {
  const ImageSquareWidget({
    super.key,
    required this.image,
    required this.width,
    required this.height,
    required this.borderColor,
  });

  final String? image;
  final double? width;
  final double? height;
  final Color? borderColor;

  @override
  State<ImageSquareWidget> createState() => _ImageSquareWidgetState();
}

class _ImageSquareWidgetState extends State<ImageSquareWidget> {
  late ImageSquareModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ImageSquareModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      elevation: 2.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(11.0),
      ),
      child: Container(
        width: widget!.width,
        height: widget!.height,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(11.0),
          border: Border.all(
            color: valueOrDefault<Color>(
              widget!.borderColor,
              FlutterFlowTheme.of(context).secondaryBackground,
            ),
            width: 1.0,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(11.0),
          child: Image.network(
            widget!.image!,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
