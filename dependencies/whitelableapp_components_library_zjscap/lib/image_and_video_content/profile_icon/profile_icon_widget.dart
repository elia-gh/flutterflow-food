import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'profile_icon_model.dart';
export 'profile_icon_model.dart';

class ProfileIconWidget extends StatefulWidget {
  const ProfileIconWidget({
    super.key,
    required this.image,
    required this.bgColor,
    required this.imageWidth,
    required this.imageHeight,
    this.buttonIconHeight,
    this.buttonIconWidth,
    this.icon,
    this.buttonIconBg,
    this.buttonIconBorder,
    bool? hasButton,
    this.gradientBorderWidth,
    this.gradientBorderHeight,
    bool? hasGradientBorder,
    this.gradientStartColor,
    this.gradientEndColor,
    this.gradientThickness,
    bool? hasBorder,
    this.borderPx,
    this.onTapIcon,
    this.uploadedProfilePic,
    this.paddingRight,
    this.paddingBottom,
    this.iconBgColor,
  })  : this.hasButton = hasButton ?? false,
        this.hasGradientBorder = hasGradientBorder ?? false,
        this.hasBorder = hasBorder ?? false;

  final String? image;
  final Color? bgColor;
  final double? imageWidth;
  final double? imageHeight;
  final double? buttonIconHeight;
  final double? buttonIconWidth;
  final Widget? icon;
  final Color? buttonIconBg;
  final Color? buttonIconBorder;
  final bool hasButton;
  final double? gradientBorderWidth;
  final double? gradientBorderHeight;
  final bool hasGradientBorder;
  final Color? gradientStartColor;
  final Color? gradientEndColor;
  final double? gradientThickness;
  final bool hasBorder;
  final double? borderPx;
  final Future Function()? onTapIcon;
  final String? uploadedProfilePic;
  final double? paddingRight;
  final double? paddingBottom;
  final Color? iconBgColor;

  @override
  State<ProfileIconWidget> createState() => _ProfileIconWidgetState();
}

class _ProfileIconWidgetState extends State<ProfileIconWidget> {
  late ProfileIconModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProfileIconModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget!.gradientBorderWidth != null
          ? widget!.gradientBorderWidth
          : widget!.imageWidth,
      height: widget!.gradientBorderHeight != null
          ? widget!.gradientBorderHeight
          : widget!.imageHeight,
      child: Stack(
        children: [
          Align(
            alignment: AlignmentDirectional(0.0, 0.0),
            child: Container(
              width: widget!.imageWidth,
              height: widget!.imageHeight,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    blurRadius: 2.32,
                    color: Color(0x33000000),
                    offset: Offset(
                      1.16,
                      -0.58,
                    ),
                  )
                ],
                borderRadius: BorderRadius.circular(100.0),
                border: Border.all(
                  color: valueOrDefault<Color>(
                    widget!.hasBorder ? widget!.bgColor : Colors.transparent,
                    FlutterFlowTheme.of(context).secondaryBackground,
                  ),
                  width: valueOrDefault<double>(
                    widget!.borderPx,
                    4.0,
                  ),
                ),
              ),
            ),
          ),
          Container(
            width: widget!.imageWidth,
            height: widget!.imageWidth,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
            ),
            child: CachedNetworkImage(
              fadeInDuration: Duration(milliseconds: 500),
              fadeOutDuration: Duration(milliseconds: 500),
              imageUrl: widget!.image!,
              fit: BoxFit.cover,
            ),
          ),
          if (widget!.hasButton)
            Align(
              alignment: AlignmentDirectional(1.0, 1.0),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(
                    0.0,
                    0.0,
                    valueOrDefault<double>(
                      widget!.paddingRight,
                      10.0,
                    ),
                    valueOrDefault<double>(
                      widget!.paddingBottom,
                      10.0,
                    )),
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    await widget.onTapIcon?.call();
                  },
                  child: Container(
                    width: valueOrDefault<double>(
                      widget!.buttonIconWidth,
                      22.0,
                    ),
                    height: valueOrDefault<double>(
                      widget!.buttonIconHeight,
                      22.0,
                    ),
                    decoration: BoxDecoration(
                      color: valueOrDefault<Color>(
                        widget!.iconBgColor,
                        FlutterFlowTheme.of(context).buttonSecondaryDefault,
                      ),
                      borderRadius: BorderRadius.circular(24.0),
                      border: Border.all(
                        color: valueOrDefault<Color>(
                          widget!.buttonIconBorder,
                          FlutterFlowTheme.of(context).strokeWhite,
                        ),
                        width: 2.9,
                      ),
                    ),
                    child: Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 1.0, 0.0, 0.0),
                        child: widget!.icon!,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          if (widget!.hasGradientBorder)
            Align(
              alignment: AlignmentDirectional(0.0, 0.0),
              child: Container(
                width: widget!.gradientBorderWidth,
                height: widget!.gradientBorderHeight,
                child: custom_widgets.GradientBorder(
                  width: widget!.gradientBorderWidth,
                  height: widget!.gradientBorderHeight,
                  startColor: widget!.gradientStartColor!,
                  endColor: widget!.gradientEndColor!,
                  thickness: widget!.gradientThickness!,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
