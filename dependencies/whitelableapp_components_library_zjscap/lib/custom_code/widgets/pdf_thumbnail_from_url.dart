// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:typed_data';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:printing/printing.dart';

/// Accepts either a raw SAS URL or a JSON-escaped one with \u0026
Future<Uint8List> _fetchPdfBytes(String url) async {
  final fixed = url.replaceAll(r'\u0026', '&'); // unescape JSON \u0026
  final uri = Uri.parse(fixed);
  final res = await http.get(uri).timeout(const Duration(seconds: 20));
  if (res.statusCode == 200) return res.bodyBytes;

  // If server returned JSON/HTML error, surface it
  String message = 'HTTP ${res.statusCode}';
  try {
    final m = jsonDecode(utf8.decode(res.bodyBytes));
    message = '$message — $m';
  } catch (_) {}
  throw HttpException('Failed to fetch PDF: $message');
}

class PdfThumbnailFromUrl extends StatefulWidget {
  final String url; // Azure SAS PDF URL
  final double width;
  final double height;
  final double dpi; // raster DPI for quality/perf tradeoff

  const PdfThumbnailFromUrl({
    super.key,
    required this.url,
    this.width = 120,
    this.height = 160,
    this.dpi = 144, // good default: crisp but still fast
  });

  @override
  State<PdfThumbnailFromUrl> createState() => _PdfThumbnailFromUrlState();
}

class _PdfThumbnailFromUrlState extends State<PdfThumbnailFromUrl> {
  Uint8List? _pngBytes; // rasterized first page as PNG
  Object? _error;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    try {
      final pdf = await _fetchPdfBytes(widget.url);

      // Rasterize first page to PNG with `printing` (cross-platform)
      final raster = Printing.raster(pdf, pages: const [1], dpi: widget.dpi);
      final page = await raster.first;
      final png = await page.toPng(); // Uint8List PNG

      if (!mounted) return;
      setState(() => _pngBytes = png);
    } catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_error != null) {
      return Container(
        width: widget.width,
        height: widget.height,
        color: Colors.black12,
        alignment: Alignment.center,
        padding: const EdgeInsets.all(8),
        child: Text(
          'PDF load failed\n$_error',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      );
    }

    if (_pngBytes == null) {
      return SizedBox(
        width: widget.width,
        height: widget.height,
        child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
      );
    }

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.memory(
          _pngBytes!,
          fit: BoxFit.cover,
          filterQuality: FilterQuality.medium,
        ),
      ),
    );
  }
}
// Set your widget name, define your parameter, and then add the
// boilerplate code using the green button on the right!
